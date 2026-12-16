/*
 * $DOC$
 * $NAME$
 * MemoWrit()
 *
 * $ONELINER$
 * Write a string to a file, replacing its contents
 *
 * $SYNTAX$
 * MemoWrit( cFileName, cString, [lAddEof := .T.] ) --> lSuccess
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * `cString`: the bytes to write.
 *
 * `lAddEof`: .T. adds a Chr(26) end-of-file mark after `cString`. .F.
 * writes `cString` alone. Omitted or NIL means .T.
 *
 * $RETURNS$
 * .T. when all bytes were written, .F. otherwise.
 *
 * $DESCRIPTION$
 * MemoWrit() creates `cFileName` anew, as FCreate() does, writes `cString`,
 * adds Chr(26) unless `lAddEof` is .F., and closes the file. An existing
 * file is replaced. Its old contents are lost.
 *
 * `cString` is written exactly as it is. Bytes such as Chr(0) are kept and
 * line ends are not changed. With the default `lAddEof` the file is one
 * byte longer than `cString`, and an empty `cString` gives a file that
 * holds only Chr(26). A Chr(26) is added even when `cString` already ends
 * with one.
 *
 * MemoRead() removes the added Chr(26) again. FileLoad() returns it.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code. When the system accepts no more bytes, it is 29.
 *
 * $NOTES$
 * MemoWrit( cFileName, cString, .F. ) does the same as FileSave(). The file
 * is created with normal attributes. `cFileName` is used as given. SET
 * DEFAULT is not applied.
 *
 * `cFileName` or `cString` that is missing or not a string, and `lAddEof`
 * that is not a logical value, raise argument error 1102. The example
 * checks these errors with s_ErrorCode(), which catches the error so that
 * the example continues.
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
 * MemoRead(), FileSave(), FileLoad(), FCreate(), FWrite(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_memowrit.txt"
   LOCAL cBad := "xdev_doc_memowrit_missing_dir/xdev_doc_memowrit.txt"

   s_Check( 'MemoWrit( cFile, "xDev" )            ', MemoWrit( cFile, "xDev" ), .T. )
   s_Check( 'FError() after success               ', FError(), 0 )
   s_Check( 'FileLoad( cFile ) has EOF            ', FileLoad( cFile ), "xDev" + Chr( 26 ) )
   s_Check( 'MemoRead( cFile ) without EOF        ', MemoRead( cFile ), "xDev" )
   s_Check( 'MemoWrit( cFile, "xDev", .T. )       ', MemoWrit( cFile, "xDev", .T. ), .T. )
   s_Check( 'FileLoad( cFile ) after .T.          ', FileLoad( cFile ), "xDev" + Chr( 26 ) )
   s_Check( 'MemoWrit( cFile, "xDev", NIL )       ', MemoWrit( cFile, "xDev", NIL ), .T. )
   s_Check( 'FileLoad( cFile ) after NIL          ', FileLoad( cFile ), "xDev" + Chr( 26 ) )
   s_Check( 'MemoWrit( cFile, "xDev", .F. )       ', MemoWrit( cFile, "xDev", .F. ), .T. )
   s_Check( 'FileLoad( cFile ) after .F.          ', FileLoad( cFile ), "xDev" )
   s_Check( 'MemoWrit( cFile, UTF-8 text )        ', MemoWrit( cFile, "żółć" + Chr( 0 ) + "αβγ" ), .T. )
   s_Check( 'MemoRead( cFile ) UTF-8 text         ', MemoRead( cFile ), "żółć" + Chr( 0 ) + "αβγ" )
   s_Check( 'MemoWrit( cFile, "ab" + EOF )        ', MemoWrit( cFile, "ab" + Chr( 26 ) ), .T. )
   s_Check( 'FileLoad( cFile ) has two EOF        ', FileLoad( cFile ), "ab" + Chr( 26 ) + Chr( 26 ) )
   s_Check( 'MemoWrit( cFile, "" )                ', MemoWrit( cFile, "" ), .T. )
   s_Check( 'FileLoad( cFile ) holds only EOF     ', FileLoad( cFile ), Chr( 26 ) )
   s_Check( 'MemoWrit( cFile, "", .F. )           ', MemoWrit( cFile, "", .F. ), .T. )
   s_Check( 'FileLoad( cFile ) is empty           ', FileLoad( cFile ), "" )
   s_Check( 'MemoWrit( cBad, "xDev" )             ', MemoWrit( cBad, "xDev" ), .F. )
   s_Check( 'FError() after failure               ', FError() <> 0, .T. )
   s_Check( 'MemoWrit( cFile ): error             ', s_ErrorCode( {|| MemoWrit( cFile ) } ), 1102 )
   s_Check( 'MemoWrit( 1, "xDev" ): error         ', s_ErrorCode( {|| MemoWrit( 1, "xDev" ) } ), 1102 )
   s_Check( 'MemoWrit( cFile, 1 ): error          ', s_ErrorCode( {|| MemoWrit( cFile, 1 ) } ), 1102 )
   s_Check( 'MemoWrit( cFile, "x", 1 ): error     ', s_ErrorCode( {|| MemoWrit( cFile, "x", 1 ) } ), 1102 )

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
