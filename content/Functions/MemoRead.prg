/*
 * $DOC$
 * $NAME$
 * MemoRead()
 *
 * $ONELINER$
 * Return the contents of a file as a string
 *
 * $SYNTAX$
 * MemoRead( cFileName, [lKeepEof] ) --> cString
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * `lKeepEof`: .T. keeps a Chr(26) end-of-file mark at the end of the file.
 * Omitted, NIL or .F. removes it.
 *
 * $RETURNS$
 * The contents of the file as a string, or "" when the file cannot be
 * opened or read.
 *
 * $DESCRIPTION$
 * MemoRead() opens `cFileName` for reading, shared with other users, reads
 * the whole file, closes it and returns its contents. Bytes such as Chr(0)
 * are kept and line ends are not changed.
 *
 * When the last byte of the file is Chr(26), it is removed unless
 * `lKeepEof` is .T. Only that one byte is removed. A Chr(26) in any other
 * place stays in the result.
 *
 * An empty file and a file that cannot be read both give "". FError() tells
 * them apart. It is 0 after success. After a failure it holds the error
 * code, 2 for a file that does not exist.
 *
 * $NOTES$
 * MemoRead() reads the same bytes as FileLoad(), but gives "" instead of
 * NIL on failure and removes the end-of-file mark. `cFileName` is used as
 * given. SET DEFAULT and SET PATH are not searched.
 *
 * `cFileName` that is missing or not a string, and `lKeepEof` that is not
 * a logical value, raise argument error 1102. The example checks these
 * errors with s_ErrorCode(), which catches the error so that the example
 * continues.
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
 * MemoWrit(), FileLoad(), FileSave(), FileExists(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_memoread.txt"
   LOCAL cMissing := "xdev_doc_memoread_missing.txt"

   FErase( cMissing )

   s_Check( 'FileSave( cFile, "xDev" + EOF )    ', FileSave( cFile, "xDev" + Chr( 26 ) ), .T. )
   s_Check( 'MemoRead( cFile )                  ', MemoRead( cFile ), "xDev" )
   s_Check( 'FError() after success             ', FError(), 0 )
   s_Check( 'MemoRead( cFile, .F. )             ', MemoRead( cFile, .F. ), "xDev" )
   s_Check( 'MemoRead( cFile, NIL )             ', MemoRead( cFile, NIL ), "xDev" )
   s_Check( 'MemoRead( cFile, .T. )             ', MemoRead( cFile, .T. ), "xDev" + Chr( 26 ) )
   s_Check( 'FileSave( cFile, "ab" + 2 EOF )    ', FileSave( cFile, "ab" + Chr( 26 ) + Chr( 26 ) ), .T. )
   s_Check( 'MemoRead( cFile ) removes one EOF  ', MemoRead( cFile ), "ab" + Chr( 26 ) )
   s_Check( 'FileSave( cFile, EOF inside )      ', FileSave( cFile, "a" + Chr( 26 ) + "b" ), .T. )
   s_Check( 'MemoRead( cFile ) keeps inner EOF  ', MemoRead( cFile ), "a" + Chr( 26 ) + "b" )
   s_Check( 'FileSave( cFile, UTF-8 text )      ', FileSave( cFile, "żółć" + Chr( 0 ) + "αβγ" ), .T. )
   s_Check( 'MemoRead( cFile ) UTF-8 text       ', MemoRead( cFile ), "żółć" + Chr( 0 ) + "αβγ" )
   s_Check( 'FileSave( cFile, "" )              ', FileSave( cFile, "" ), .T. )
   s_Check( 'MemoRead( cFile ) of empty file    ', MemoRead( cFile ), "" )
   s_Check( 'FError() after empty file          ', FError(), 0 )
   s_Check( 'MemoRead( cMissing )               ', MemoRead( cMissing ), "" )
   s_Check( 'FError() after missing file        ', FError(), 2 )
   s_Check( 'MemoRead(): error                  ', s_ErrorCode( {|| MemoRead() } ), 1102 )
   s_Check( 'MemoRead( 1 ): error               ', s_ErrorCode( {|| MemoRead( 1 ) } ), 1102 )
   s_Check( 'MemoRead( cFile, 1 ): error        ', s_ErrorCode( {|| MemoRead( cFile, 1 ) } ), 1102 )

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
