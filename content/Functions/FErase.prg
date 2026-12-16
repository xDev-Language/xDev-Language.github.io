/*
 * $DOC$
 * $NAME$
 * FErase()
 *
 * $ONELINER$
 * Delete a file from disk
 *
 * $SYNTAX$
 * FErase( cFile ) --> nSuccess
 *
 * $ARGUMENTS$
 * `cFile`: the name of the file to delete, with a path when needed.
 *
 * $RETURNS$
 * 0 when the file was deleted, F_ERROR (-1) when it was not.
 *
 * $DESCRIPTION$
 * FErase() deletes one file. The name is used as given. Wildcards are not
 * expanded. Use FileDelete() to delete files by a mask.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code, for example 2 when the file does not exist.
 *
 * $NOTES$
 * The file does not go to the recycle bin.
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
 * FileDelete(), DeleteFile(), FError(), FRename(), FileExists()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_test.txt"

   MemoWrit( cFile, "xDev", .F. )

   s_Check( 'FErase( cFile )              ', FErase( cFile ), 0 )
   s_Check( 'FError() after success       ', FError(), 0 )
   s_Check( 'FileExists( cFile )          ', FileExists( cFile ), .F. )
   s_Check( 'FErase( cFile ) again        ', FErase( cFile ), -1 )
   s_Check( 'FError() for a missing file  ', FError(), 2 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
