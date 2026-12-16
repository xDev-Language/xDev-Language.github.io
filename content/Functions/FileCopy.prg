/*
 * $DOC$
 * $NAME$
 * FileCopy()
 *
 * $ONELINER$
 * Copy a file, replacing the target
 *
 * $SYNTAX$
 * FileCopy( cSource, cTarget ) --> nResult
 *
 * $ARGUMENTS$
 * `cSource`: the name of the file to copy, with a path when needed.
 *
 * `cTarget`: the name of the copy, with a path when needed.
 *
 * $RETURNS$
 * 0 when the file was copied, -1 when it was not.
 *
 * $DESCRIPTION$
 * FileCopy() copies all bytes of `cSource` to `cTarget`. An existing
 * `cTarget` is replaced. Its old contents are lost. `cSource` stays.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code.
 *
 * On Linux the copy gets the permission bits of `cSource`. A copy of a file
 * onto itself fails there with FError() 13.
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
 * FileMove(), FRename(), FileAppend(), FileExists(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cSource := "xdev_doc_test.txt"
   LOCAL cTarget := "xdev_doc_test2.txt"
   LOCAL cMissing := "xdev_doc_missing.txt"

   MemoWrit( cSource, "xDev", .F. )
   MemoWrit( cTarget, "old and longer data", .F. )

   s_Check( 'FileCopy( cSource, cTarget )   ', FileCopy( cSource, cTarget ), 0 )
   s_Check( 'FError() after success         ', FError(), 0 )
   s_Check( 'MemoRead( cTarget )            ', MemoRead( cTarget ), "xDev" )
   s_Check( 'FileExists( cSource )          ', FileExists( cSource ), .T. )
   s_Check( 'FileCopy( cMissing, cTarget )  ', FileCopy( cMissing, cTarget ), -1 )
   s_Check( 'FileCopy( 1, cTarget ): error  ', s_ErrorCode( {|| FileCopy( 1, cTarget ) } ), 1102 )
   s_Check( 'FileCopy( cSource ): error     ', s_ErrorCode( {|| FileCopy( cSource ) } ), 1102 )

   FErase( cSource )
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
