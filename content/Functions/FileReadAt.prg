/*
 * $DOC$
 * $NAME$
 * FileReadAt()
 *
 * $ONELINER$
 * Read bytes at a given offset without moving the file position
 *
 * $SYNTAX$
 * FileReadAt( pHandle, @cBuffer, nToRead, nOffset ) --> nRead | -1
 *
 * $ARGUMENTS$
 * `pHandle`: a file resource open for reading, as returned by FileOpen()
 * or FileTemp().
 *
 * `cBuffer`: a preallocated string passed by reference. It receives the
 * bytes read.
 *
 * `nToRead`: the number of bytes to read, limited to the byte length of
 * `cBuffer`. Zero or a negative value reads nothing.
 *
 * `nOffset`: the byte offset in the file where reading starts, counted
 * from 0 at the start of the file.
 *
 * $RETURNS$
 * The number of bytes read, or -1 on failure. 0 means that no bytes were
 * read, for example when `nOffset` is at or past the end of the file, when
 * `nToRead` is not positive or when `cBuffer` is empty.
 *
 * $DESCRIPTION$
 * FileReadAt() reads up to `nToRead` bytes starting at `nOffset`, in one
 * read operation. The current position of `pHandle`, used by FileRead()
 * and FileSeek(), is not changed.
 *
 * Only the first `nRead` bytes of `cBuffer` are replaced. The rest of the
 * buffer and its byte length stay as they were. When nothing is read or the
 * call fails, `cBuffer` is not changed.
 *
 * All counts and offsets are bytes, not characters. A read that ends
 * inside a multibyte UTF-8 character leaves only part of that character in
 * `cBuffer`.
 *
 * FError() is set after each call. It is 0 after success and at the end of
 * the file. After a failure it holds the error code, 6 for a resource that
 * was closed with FileClose(). A negative `nOffset` fails.
 *
 * $NOTES$
 * On Linux the read uses the system positioned read. On Windows the
 * function saves the position, moves to `nOffset`, reads and moves back,
 * so another copy of the same resource used at the same time can see the
 * position change.
 *
 * `pHandle` that is not a file resource, `cBuffer` that is not a string
 * passed by reference, and `nToRead` or `nOffset` that is missing or not a
 * number raise argument error 1102. The example checks these errors with
 * s_ErrorCode(), which catches the error so that the example continues.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * fileio.ch
 *
 * $SEEALSO$
 * FileReadLen(), FileWriteAt(), FileOpen(), FileRead(), FileSeek(), FileClose(), FileError(), FError()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_filereadat.bin"
   LOCAL pFile
   LOCAL cBuffer := Space( 4 )
   LOCAL cEmpty := ""

   /* 18 bytes: "0123456789" and four 2-byte letters */
   s_Check( 'FileSave( cFile, cData )              ', FileSave( cFile, "0123456789" + "żółć" ), .T. )

   pFile := FileOpen( cFile )
   s_Check( 'FileOpen( cFile ) gives a resource    ', pFile == NIL, .F. )
   IF pFile == NIL
      FErase( cFile )
      RETURN
   ENDIF

   s_Check( 'FileReadAt( 4 bytes at 2 )            ', FileReadAt( pFile, @cBuffer, 4, 2 ), 4 )
   s_Check( 'cBuffer                               ', cBuffer, "2345" )
   s_Check( 'FError() after success                 ', FError(), 0 )
   s_Check( 'Position unchanged                    ', FileSeek( pFile, 0, FS_RELATIVE ), 0 )
   s_Check( 'FileReadLen() reads from position 0   ', FileReadLen( pFile, 3 ), "012" )
   s_Check( 'FileReadAt( 10 bytes at 8 )           ', FileReadAt( pFile, @cBuffer, 10, 8 ), 4 )
   s_Check( 'cBuffer limited to 4 bytes            ', cBuffer, "89ż" )
   s_Check( 'Position still 3                      ', FileSeek( pFile, 0, FS_RELATIVE ), 3 )
   cBuffer := Space( 4 )
   s_Check( 'FileReadAt( 2 bytes at 0 )            ', FileReadAt( pFile, @cBuffer, 2, 0 ), 2 )
   s_Check( 'cBuffer keeps the rest                ', cBuffer, "01  " )
   cBuffer := Space( 4 )
   s_Check( 'FileReadAt( 4 bytes at 16 )           ', FileReadAt( pFile, @cBuffer, 4, 16 ), 2 )
   s_Check( 'cBuffer near the end                  ', cBuffer, "ć  " )
   s_Check( 'FileReadAt( 4 bytes at 100 )          ', FileReadAt( pFile, @cBuffer, 4, 100 ), 0 )
   s_Check( 'FError() past the end                 ', FError(), 0 )
   s_Check( 'cBuffer unchanged                     ', cBuffer, "ć  " )
   s_Check( 'FileReadAt( 0 bytes at 0 )            ', FileReadAt( pFile, @cBuffer, 0, 0 ), 0 )
   s_Check( 'FileReadAt( -1 bytes at 0 )           ', FileReadAt( pFile, @cBuffer, -1, 0 ), 0 )
   s_Check( 'FileReadAt() into empty buffer        ', FileReadAt( pFile, @cEmpty, 4, 0 ), 0 )
   s_Check( 'FileReadAt( 4 bytes at -1 )           ', FileReadAt( pFile, @cBuffer, 4, -1 ), -1 )
   s_Check( 'FError() after negative offset        ', FError() <> 0, .T. )
   s_Check( 'cBuffer unchanged after failure       ', cBuffer, "ć  " )

   s_Check( 'Not by reference: error               ', s_ErrorCode( {|| FileReadAt( pFile, cBuffer, 4, 0 ) } ), 1102 )
   s_Check( 'Not a file resource: error            ', s_ErrorCode( {|| FileReadAt( 1, @cBuffer, 4, 0 ) } ), 1102 )
   s_Check( 'Non-numeric nToRead: error            ', s_ErrorCode( {|| FileReadAt( pFile, @cBuffer, "4", 0 ) } ), 1102 )
   s_Check( 'Missing nOffset: error                ', s_ErrorCode( {|| FileReadAt( pFile, @cBuffer, 4 ) } ), 1102 )

   s_Check( 'FileClose( pFile )                    ', FileClose( pFile ), .T. )
   s_Check( 'FileReadAt() after FileClose()        ', FileReadAt( pFile, @cBuffer, 4, 0 ), -1 )
   s_Check( 'FError() after FileClose()            ', FError(), 6 )

   FErase( cFile )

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
