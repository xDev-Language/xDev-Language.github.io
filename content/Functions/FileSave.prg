/*
 * $DOC$
 * $NAME$
 * FileSave()
 *
 * $ONELINER$
 * Write a string to a file, replacing its contents
 *
 * $SYNTAX$
 * FileSave( cFileName, cData ) --> lOK
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * `cData`: the bytes to write.
 *
 * $RETURNS$
 * `.T.` when all bytes were written, `.F.` otherwise.
 *
 * $DESCRIPTION$
 * FileSave() creates `cFileName` anew, as FCreate() does, writes all bytes
 * of `cData` and closes the file. An existing file is replaced. Its old
 * contents are lost. An empty `cData` gives an empty file.
 *
 * `cData` is written exactly as it is. Nothing is added at the end, and
 * bytes such as Chr(0) are kept.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code. When the system accepts no more bytes, it is 29.
 *
 * $NOTES$
 * `cFileName` or `cData` that is missing or not a string raises an
 * argument error.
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
 * FileStr(), FCreate(), FWrite(), FileAppend(), FileExists(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_test.txt"
   LOCAL cBad := "xdev_doc_missing_dir/xdev_doc_test.txt"

   s_Check( 'FileSave( cFile, "xDev" )     ', FileSave( cFile, "xDev" ), .T. )
   s_Check( 'FError() after success        ', FError(), 0 )
   s_Check( 'MemoRead( cFile )             ', MemoRead( cFile ), "xDev" )
   s_Check( 'FileSave( cFile, "" )         ', FileSave( cFile, "" ), .T. )
   s_Check( 'MemoRead( cFile ) after ""    ', MemoRead( cFile ), "" )
   s_Check( 'FileSave( cBad, "xDev" )      ', FileSave( cBad, "xDev" ), .F. )
   s_Check( 'FileSave( cFile ): error      ', s_ErrorCode( {|| FileSave( cFile ) } ), 1102 )
   s_Check( 'FileSave( cFile, 1 ): error   ', s_ErrorCode( {|| FileSave( cFile, 1 ) } ), 1102 )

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
