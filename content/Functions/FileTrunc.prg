/*
 * $DOC$
 * $NAME$
 * FileTrunc()
 *
 * $ONELINER$
 * Set the length of an open file without moving its position
 *
 * $SYNTAX$
 * FileTrunc( pHandle, [nOffset := 0] ) --> lOK
 *
 * $ARGUMENTS$
 * `pHandle`: a file handle returned by FileOpen() or FileTemp(), open for
 * writing.
 * `nOffset`: the new length of the file in bytes. Omitted or NIL means 0,
 * which empties the file.
 *
 * $RETURNS$
 * .T. when the length was set, otherwise .F.. FError() gives the error
 * code, 0 after a successful call.
 *
 * $DESCRIPTION$
 * FileTrunc() cuts the file at `nOffset` bytes. The bytes after that point
 * are lost. An `nOffset` larger than the file extends it, and the new bytes
 * read back as zero bytes.
 *
 * The current file position does not change, even when it is now past the
 * end of the file. Move it with FileSeek() when needed.
 *
 * $NOTES$
 * A closed handle returns .F. and sets FError() to 6. A negative `nOffset`
 * returns .F. with a non-zero FError(). A handle opened for reading only
 * also returns .F. with a non-zero FError().
 *
 * `pHandle` that is missing or not a file handle (a numeric handle of
 * FOpen() too), and `nOffset` that is given and is neither NIL nor numeric,
 * raise argument error 1102.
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
 * FileWriteAt(), FileWrite(), FileSize(), FileSeek(), FileOpen(), FileClose(), FileError(), FWrite()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cName := "xdev-doc-filetrunc.tmp"
   LOCAL pFile

   FileSave( cName, "abcdef" )
   pFile := FileOpen( cName, FO_READWRITE )
   IF pFile == NIL
      QOut( "Open test file: ERROR", FError() )
      FErase( cName )
      RETURN
   ENDIF

   FileSeek( pFile, 4 )
   s_Check( 'Cut to 3 bytes                  ', FileTrunc( pFile, 3 ), .T. )
   s_Check( 'FError() after success          ', FError(), 0 )
   s_Check( 'New size                        ', FileSize( pFile ), 3 )
   s_Check( 'Position stays at 4             ', FileSeek( pFile, 0, FS_RELATIVE ), 4 )
   s_Check( 'Extend to 5 bytes               ', FileTrunc( pFile, 5 ), .T. )
   s_Check( 'Extended size                   ', FileSize( pFile ), 5 )
   FileSeek( pFile, 0 )
   s_Check( 'Contents after extending        ', FileReadLen( pFile, 10 ), "abc" + Replicate( BChr( 0 ), 2 ) )
   s_Check( 'Negative offset: expected .F.   ', FileTrunc( pFile, -1 ), .F. )
   s_Check( 'Negative offset sets FError()   ', FError() != 0, .T. )
   s_Check( 'Size after negative offset      ', FileSize( pFile ), 5 )
   s_Check( 'Omitted nOffset empties the file', FileTrunc( pFile ), .T. )
   s_Check( 'Empty file                      ', FileSize( pFile ), 0 )
   FileClose( pFile )

   s_Check( 'Closed handle: expected .F.     ', FileTrunc( pFile, 1 ), .F. )
   s_Check( 'Closed handle FError()          ', FError(), 6 )
   s_Check( 'Missing handle: error 1102      ', s_ErrorCode( {|| FileTrunc() } ), 1102 )
   s_Check( 'File name: error 1102           ', s_ErrorCode( {|| FileTrunc( cName ) } ), 1102 )
   s_Check( 'String nOffset: error 1102      ', s_ErrorCode( {|| FileTrunc( pFile, "3" ) } ), 1102 )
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
