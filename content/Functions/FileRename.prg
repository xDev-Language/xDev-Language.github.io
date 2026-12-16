/*
 * $DOC$
 * $NAME$
 * FileRename()
 *
 * $ONELINER$
 * Rename a file without replacing an existing target
 *
 * $SYNTAX$
 * FileRename( cSource, cTarget ) --> nResult
 *
 * $ARGUMENTS$
 * `cSource`: the current name of the file, with a path when needed.
 *
 * `cTarget`: the new name of the file, with a path when needed.
 *
 * $RETURNS$
 * 0 when the file was renamed, -1 when it was not.
 *
 * $DESCRIPTION$
 * FileRename() gives `cSource` the name `cTarget`. The names are used as
 * given. Wildcards are not expanded. `cSource` may also be a directory.
 *
 * An existing `cTarget` is never replaced. When `cTarget` exists the call
 * fails and both files stay as they were. This differs from FileMove(),
 * which replaces the target.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code:
 *
 * - 2 when `cSource` does not exist.
 * - When `cTarget` exists: 80 on Linux. On Windows the code that Windows
 *   reports, usually 183.
 * - Another system error code for other failures.
 *
 * $NOTES$
 * On Linux the two names must be on the same file system. FileRename()
 * does not copy the file. Use FileMove() to move a file to another drive
 * or file system.
 *
 * On Linux the check for an existing target is done by the file system
 * in the same step as the rename. A file system that cannot do this makes
 * FileRename() fail with FError() 13.
 *
 * `cSource` or `cTarget` that is missing or not a string raises argument
 * error 1102.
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
 * FRename(), FileMove(), FileExists(), FErase(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cOld := "xdev_doc_filerename.txt"
   LOCAL cNew := "xdev_doc_filerename2.txt"

   MemoWrit( cOld, "first", .F. )

   s_Check( 'FileRename( cOld, cNew )           ', FileRename( cOld, cNew ), 0 )
   s_Check( 'FError() after success            ', FError(), 0 )
   s_Check( 'FileExists( cOld )                 ', FileExists( cOld ), .F. )
   s_Check( 'MemoRead( cNew )                   ', MemoRead( cNew ), "first" )

   MemoWrit( cOld, "second", .F. )

   s_Check( 'Existing target is kept            ', FileRename( cOld, cNew ), -1 )
   s_Check( 'FError() is set                    ', FError() != 0, .T. )
   s_Check( 'MemoRead( cNew ) unchanged         ', MemoRead( cNew ), "first" )
   s_Check( 'MemoRead( cOld ) unchanged         ', MemoRead( cOld ), "second" )

   FErase( cOld )

   s_Check( 'Missing source                     ', FileRename( cOld, cOld + ".bak" ), -1 )
   s_Check( 'FError() for a missing source      ', FError(), 2 )
   s_Check( 'FileRename( 1, cNew ): error       ', s_ErrorCode( {|| FileRename( 1, cNew ) } ), 1102 )
   s_Check( 'FileRename( cNew ): error          ', s_ErrorCode( {|| FileRename( cNew ) } ), 1102 )

   FErase( cNew )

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
