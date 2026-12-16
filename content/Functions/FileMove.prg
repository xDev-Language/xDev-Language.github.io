/*
 * $DOC$
 * $NAME$
 * FileMove()
 *
 * $ONELINER$
 * Move a file, replacing the target
 *
 * $SYNTAX$
 * FileMove( cSource, cTarget ) --> nResult
 *
 * $ARGUMENTS$
 * `cSource`: the name of the file to move, with a path when needed.
 *
 * `cTarget`: the new name of the file, with a path when needed.
 *
 * $RETURNS$
 * 0 when the file was moved, -1 when it was not.
 *
 * $DESCRIPTION$
 * FileMove() renames `cSource` to `cTarget`. An existing `cTarget` is
 * replaced. After success `cSource` no longer exists.
 *
 * When the two names are on different drives or file systems, a simple
 * rename is not possible. FileMove() then copies the file and deletes
 * `cSource`. In this case `cSource` must be a file. A directory fails with
 * FError() 50. On Linux the copy keeps the modification time of `cSource`.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code.
 *
 * $NOTES$
 * `cSource` or `cTarget` that is missing or not a string raises an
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
 * FRename(), FileCopy(), FErase(), FileExists(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cSource := "xdev_doc_test.txt"
   LOCAL cTarget := "xdev_doc_test2.txt"

   MemoWrit( cSource, "xDev", .F. )
   MemoWrit( cTarget, "old and longer data", .F. )

   s_Check( 'FileMove( cSource, cTarget )        ', FileMove( cSource, cTarget ), 0 )
   s_Check( 'FError() after success              ', FError(), 0 )
   s_Check( 'MemoRead( cTarget )                 ', MemoRead( cTarget ), "xDev" )
   s_Check( 'FileExists( cSource )               ', FileExists( cSource ), .F. )
   s_Check( 'FileMove( cSource, cTarget ) again  ', FileMove( cSource, cTarget ), -1 )
   s_Check( 'FileMove( 1, cTarget ): error       ', s_ErrorCode( {|| FileMove( 1, cTarget ) } ), 1102 )
   s_Check( 'FileMove( cTarget ): error          ', s_ErrorCode( {|| FileMove( cTarget ) } ), 1102 )

   FErase( cTarget )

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
