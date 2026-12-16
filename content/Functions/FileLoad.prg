/*
 * $DOC$
 * $NAME$
 * FileLoad()
 *
 * $ONELINER$
 * Read a whole file into a string
 *
 * $SYNTAX$
 * FileLoad( cFileName, [nMaxSize] ) --> cData | NIL
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * `nMaxSize`: the largest number of bytes to read. Omitted or NIL reads
 * the whole file. The integer part of the number is used.
 *
 * $RETURNS$
 * The bytes of the file as a string, or NIL when the file cannot be opened
 * or read.
 *
 * $DESCRIPTION$
 * FileLoad() opens `cFileName` for reading, shared with other users,
 * reads it from the start, closes it and returns its contents. The file is
 * read exactly as it is. Bytes such as Chr(0) and Chr(26) are kept and line
 * ends are not changed.
 *
 * `nMaxSize` counts bytes, not characters. With `nMaxSize` the result holds
 * at most that many bytes from the start of the file. A limit that falls
 * inside a multibyte UTF-8 character cuts that character. `nMaxSize` 0 gives
 * "" for a file that can be opened. A shorter file is returned whole.
 *
 * An empty file gives "". A file that does not exist, a directory or a file
 * that cannot be read gives NIL.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code, 2 for a file that does not exist.
 *
 * $NOTES$
 * `cFileName` is used as given. SET DEFAULT and SET PATH are not searched.
 *
 * `cFileName` that is missing or not a string, and `nMaxSize` that is not
 * a number or is negative, raise argument error 1102. The example checks
 * these errors with s_ErrorCode(), which catches the error so that the
 * example continues.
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
 * MemoRead(), FileSave(), MemoWrit(), FileExists(), FOpen(), FRead(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_fileload.bin"
   LOCAL cMissing := "xdev_doc_fileload_missing.bin"
   LOCAL cData := "xDev" + Chr( 0 ) + "żółć"

   FErase( cMissing )

   s_Check( 'FileSave( cFile, cData )         ', FileSave( cFile, cData ), .T. )
   s_Check( 'FileLoad( cFile )                ', FileLoad( cFile ), cData )
   s_Check( 'FError() after success           ', FError(), 0 )
   s_Check( 'FileLoad( cFile, NIL )           ', FileLoad( cFile, NIL ), cData )
   s_Check( 'FileLoad( cFile, 4 )             ', FileLoad( cFile, 4 ), "xDev" )
   s_Check( 'FileLoad( cFile, 7 ) bytes       ', FileLoad( cFile, 7 ), "xDev" + Chr( 0 ) + "ż" )
   s_Check( 'Len( FileLoad( cFile, 7 ) )      ', Len( FileLoad( cFile, 7 ) ), 6 )
   s_Check( 'FileLoad( cFile, 4.9 )           ', FileLoad( cFile, 4.9 ), "xDev" )
   s_Check( 'FileLoad( cFile, 0 )             ', FileLoad( cFile, 0 ), "" )
   s_Check( 'FileLoad( cFile, 100 )           ', FileLoad( cFile, 100 ), cData )
   s_Check( 'FileSave( cFile, "" )            ', FileSave( cFile, "" ), .T. )
   s_Check( 'FileLoad( cFile ) of empty file  ', FileLoad( cFile ), "" )
   s_Check( 'FileLoad( cMissing )             ', FileLoad( cMissing ), NIL )
   s_Check( 'FError() after missing file      ', FError(), 2 )
   s_Check( 'FileLoad( cMissing, 0 )          ', FileLoad( cMissing, 0 ), NIL )
   s_Check( 'FileLoad( "." ) directory        ', FileLoad( "." ), NIL )
   s_Check( 'FileLoad(): error                ', s_ErrorCode( {|| FileLoad() } ), 1102 )
   s_Check( 'FileLoad( 1 ): error             ', s_ErrorCode( {|| FileLoad( 1 ) } ), 1102 )
   s_Check( 'FileLoad( cFile, -1 ): error     ', s_ErrorCode( {|| FileLoad( cFile, -1 ) } ), 1102 )
   s_Check( 'FileLoad( cFile, "4" ): error    ', s_ErrorCode( {|| FileLoad( cFile, "4" ) } ), 1102 )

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
