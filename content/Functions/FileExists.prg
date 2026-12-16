/*
 * $DOC$
 * $NAME$
 * FileExists()
 *
 * $ONELINER$
 * Check whether a regular file exists
 *
 * $SYNTAX$
 * FileExists( cFileName, [@cResolved] ) --> lExists
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * `cResolved`: an optional variable passed by reference. It gets
 * `cFileName` when the file exists and an empty string when it does not.
 *
 * $RETURNS$
 * `.T.` when `cFileName` is a regular file, `.F.` otherwise.
 *
 * $DESCRIPTION$
 * FileExists() checks one name. Wildcards are not expanded. A directory
 * gives `.F.`, and so does a device on Windows.
 *
 * `cResolved` gets the name exactly as given. FileExists() does not add a
 * path or change the case of the name.
 *
 * FError() is set after each call. It is 0 when the name exists.
 *
 * $NOTES$
 * `cFileName` that is missing or not a string raises an argument error.
 * A second argument that is not NIL and not passed by reference raises an
 * argument error too.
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
 * FileAttr(), FErase(), FRename(), FileCopy(), FileMove(), FileSave()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_test.txt"
   LOCAL cFound := NIL

   MemoWrit( cFile, "xDev", .F. )

   s_Check( 'FileExists( cFile )                 ', FileExists( cFile ), .T. )
   s_Check( 'FileExists( cFile, @cFound )        ', FileExists( cFile, @cFound ), .T. )
   s_Check( 'cFound                              ', cFound, cFile )
   s_Check( 'FileExists( "." )                   ', FileExists( "." ), .F. )

   FErase( cFile )

   s_Check( 'FileExists( cFile ) after FErase()  ', FileExists( cFile, @cFound ), .F. )
   s_Check( 'cFound after FErase()               ', cFound, "" )
   s_Check( 'FileExists( 1 ): argument error     ', s_ErrorCode( {|| FileExists( 1 ) } ), 1102 )
   s_Check( 'FileExists( cFile, "x" ): error     ', s_ErrorCode( {|| FileExists( cFile, "x" ) } ), 1102 )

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
