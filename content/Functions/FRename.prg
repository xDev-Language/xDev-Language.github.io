/*
 * $DOC$
 * $NAME$
 * FRename()
 *
 * $ONELINER$
 * Change the name of a file
 *
 * $SYNTAX$
 * FRename( cOldFile, cNewFile ) --> nSuccess
 *
 * $ARGUMENTS$
 * `cOldFile`: the current name of the file, with a path when needed.
 *
 * `cNewFile`: the new name of the file, with a path when needed.
 *
 * $RETURNS$
 * 0 when the file was renamed, F_ERROR (-1) when it was not.
 *
 * $DESCRIPTION$
 * FRename() gives a file a new name. The names are used as given.
 * Wildcards are not expanded.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code, for example 2 when `cOldFile` does not exist.
 *
 * $NOTES$
 * FRename() passes both names to the operating system. It does not check
 * `cNewFile` first. Whether an existing `cNewFile` is replaced depends on
 * the system. Use FileMove() when the target must be replaced.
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
 * FileMove(), FileCopy(), FErase(), FError(), FileExists()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cOld := "xdev_doc_test.txt"
   LOCAL cNew := "xdev_doc_test2.txt"

   MemoWrit( cOld, "xDev", .F. )

   s_Check( 'FRename( cOld, cNew )        ', FRename( cOld, cNew ), 0 )
   s_Check( 'FError() after success       ', FError(), 0 )
   s_Check( 'FileExists( cOld )           ', FileExists( cOld ), .F. )
   s_Check( 'MemoRead( cNew )             ', MemoRead( cNew ), "xDev" )
   s_Check( 'FRename( cOld, cNew ) again  ', FRename( cOld, cNew ), -1 )
   s_Check( 'FError() for a missing file  ', FError(), 2 )

   FErase( cNew )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
