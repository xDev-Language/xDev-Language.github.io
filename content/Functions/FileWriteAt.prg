/*
 * $DOC$
 * $NAME$
 * FileWriteAt()
 *
 * $ONELINER$
 * Write bytes at a given offset without moving the file position
 *
 * $SYNTAX$
 * FileWriteAt( pHandle, cBuffer, nToWrite, nOffset ) --> nWritten | -1
 *
 * $ARGUMENTS$
 * `pHandle`: a file handle returned by FileOpen() or FileTemp(), open for
 * writing.
 * `cBuffer`: the string that holds the bytes to write.
 * `nToWrite`: the number of bytes to write. A value larger than the byte
 * length of `cBuffer` is limited to that length. Zero or a negative value
 * writes nothing.
 * `nOffset`: the byte offset in the file where writing starts, counted
 * from 0.
 *
 * $RETURNS$
 * The number of bytes written, 0 when there was nothing to write, or -1 on
 * failure. FError() gives the error code, 0 after a successful call.
 *
 * $DESCRIPTION$
 * FileWriteAt() writes at `nOffset` and leaves the current file position
 * where it was, so a following FileRead() or FileWrite() continues from the
 * old position.
 *
 * `nToWrite` and `nOffset` count bytes, not characters. A UTF-8 character
 * takes one to four bytes, and a `nToWrite` that ends inside a character
 * writes only the first bytes of it.
 *
 * An offset past the end of the file extends the file. The gap between the
 * old end and `nOffset` reads back as zero bytes.
 *
 * A request for zero bytes returns 0 and leaves the file unchanged. It does
 * not cut the file as FWrite() with zero bytes does.
 *
 * $NOTES$
 * A closed handle returns -1 and sets FError() to 6. A negative `nOffset`
 * returns -1 with a non-zero FError() and writes nothing. A handle opened
 * for reading only returns -1, FError() is 5 on Windows and 6 on Linux.
 *
 * On Windows the function moves to `nOffset`, writes and moves back to the
 * old position. If moving back fails, it returns -1 although the bytes were
 * written. On Linux the position is never moved.
 *
 * `pHandle` that is not a file handle (a numeric handle of FOpen() too),
 * `cBuffer` that is not a string, and `nToWrite` or `nOffset` that is
 * missing or not numeric raise argument error 1102.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * FileWrite(), FileReadAt(), FileOpen(), FileSeek(), FileSize(), FileClose(), FileTrunc(), FileError(), FWrite()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cName := "xdev-doc-filewriteat.tmp"
   LOCAL pFile

   FileSave( cName, "abcdef" )
   pFile := FileOpen( cName, FO_READWRITE )
   IF pFile == NIL
      QOut( "Open test file: ERROR", FError() )
      FErase( cName )
      RETURN
   ENDIF

   FileSeek( pFile, 2 )
   s_Check( 'Write "XY" at offset 1           ', FileWriteAt( pFile, "XY", 2, 1 ), 2 )
   s_Check( 'FError() after success          ', FError(), 0 )
   s_Check( 'Position stays at 2             ', FileSeek( pFile, 0, FS_RELATIVE ), 2 )
   s_Check( 'nToWrite limited to the buffer  ', FileWriteAt( pFile, "Z", 10, 5 ), 1 )
   s_Check( 'nToWrite 0 writes nothing       ', FileWriteAt( pFile, "Q", 0, 0 ), 0 )
   s_Check( 'Negative nToWrite writes nothing', FileWriteAt( pFile, "Q", -1, 0 ), 0 )
   s_Check( 'File size unchanged             ', FileSize( pFile ), 6 )
   s_Check( '"ż" at offset 6 is 2 bytes      ', FileWriteAt( pFile, "ż", 2, 6 ), 2 )
   s_Check( 'Write past the end              ', FileWriteAt( pFile, "!", 1, 10 ), 1 )
   s_Check( 'File size after the gap         ', FileSize( pFile ), 11 )
   s_Check( 'Negative offset: expected -1    ', FileWriteAt( pFile, "a", 1, -1 ), -1 )
   s_Check( 'Negative offset sets FError()   ', FError() != 0, .T. )
   s_Check( 'Position still 2                ', FileSeek( pFile, 0, FS_RELATIVE ), 2 )
   FileClose( pFile )

   s_Check( 'File contents                   ', FileLoad( cName ), "aXYdeZż" + Replicate( BChr( 0 ), 2 ) + "!" )
   s_Check( 'Closed handle: expected -1      ', FileWriteAt( pFile, "a", 1, 0 ), -1 )
   s_Check( 'Closed handle FError()          ', FError(), 6 )

   pFile := FileOpen( cName, FO_READ )
   IF pFile != NIL
      s_Check( 'Read-only handle: expected -1   ', FileWriteAt( pFile, "a", 1, 0 ), -1 )
      FileClose( pFile )
   ENDIF

   s_Check( 'Missing nToWrite: error 1102    ', s_ErrorCode( {|| FileWriteAt( pFile, "a" ) } ), 1102 )
   s_Check( 'Numeric handle: error 1102      ', s_ErrorCode( {|| FileWriteAt( 1, "a", 1, 0 ) } ), 1102 )
   s_Check( 'Numeric buffer: error 1102      ', s_ErrorCode( {|| FileWriteAt( pFile, 1, 1, 0 ) } ), 1102 )
   s_Check( 'Test file removed               ', FErase( cName ), 0 )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
