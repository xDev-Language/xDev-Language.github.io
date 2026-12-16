/*
 * $DOC$
 * $NAME$
 * DirChange()
 *
 * $ONELINER$
 * Change the current directory
 *
 * $SYNTAX$
 * DirChange( cDirName ) --> nSuccess
 *
 * $ARGUMENTS$
 * `cDirName`: the name of the new current directory, with or without a
 * path.
 *
 * $RETURNS$
 * 0 when the current directory was changed. Otherwise the error code of
 * the operating system.
 *
 * $DESCRIPTION$
 * DirChange() makes `cDirName` the current directory of the program. A
 * relative name starts from the current directory, so ".." moves one
 * level up.
 *
 * Files and directories named without a path are then looked up in the
 * new current directory.
 *
 * $NOTES$
 * DirChange() sets FError() to the same value it returns.
 *
 * `cDirName` that is missing or not a string raises an argument error.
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
 * CurDir(), DirName(), DirExists(), DirMake(), DirRemove(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_test_dir"
   LOCAL nResult

   DirMake( cDir )

   s_Check( 'DirChange( cDir )                 ', DirChange( cDir ), 0 )
   s_Check( 'Right( CurDir(), Len( cDir ) )    ', Right( CurDir(), Len( cDir ) ), cDir )
   s_Check( 'DirChange( ".." )                 ', DirChange( ".." ), 0 )
   s_Check( 'DirExists( cDir )                 ', DirExists( cDir ), .T. )

   nResult := DirChange( "xdev_doc_test_missing" )
   s_Check( 'DirChange( missing ) != 0         ', nResult != 0, .T. )
   s_Check( 'FError() == nResult               ', FError() == nResult, .T. )
   s_Check( 'DirChange( 1 ): expected error    ', s_Fails( {|| DirChange( 1 ) } ), .T. )

   DirRemove( cDir )

RETURN

STATIC FUNCTION s_Fails( bAction )

   LOCAL lFailed := .F.
   LOCAL bError := ErrorBlock( {| oError | Break( oError ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER
      lFailed := .T.
   ENDSEQUENCE
   ErrorBlock( bError )

RETURN lFailed

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
