/*
 * $DOC$
 * $NAME$
 * DirRemove()
 *
 * $ONELINER$
 * Remove an empty directory
 *
 * $SYNTAX$
 * DirRemove( cDirName ) --> nSuccess
 *
 * $ARGUMENTS$
 * `cDirName`: the name of the directory to remove, with or without a path.
 *
 * $RETURNS$
 * 0 when the directory was removed. Otherwise the error code of the
 * operating system.
 *
 * $DESCRIPTION$
 * DirRemove() removes one directory. The directory must be empty. A
 * directory that still holds files or subdirectories is not removed, and
 * the result is not 0. Remove its contents first, from the bottom up.
 *
 * A name without a path is looked up in the current directory.
 *
 * $NOTES$
 * DirRemove() sets FError() to the same value it returns.
 *
 * A missing directory is an error, so the result is not 0.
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
 * DirMake(), MakeDir(), DirBuild(), DirExists(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_test_dir"
   LOCAL nResult

   DirMake( cDir )
   s_Check( 'DirRemove( cDir )                 ', DirRemove( cDir ), 0 )
   s_Check( 'DirExists( cDir )                 ', DirExists( cDir ), .F. )

   nResult := DirRemove( cDir )
   s_Check( 'DirRemove( missing ) != 0         ', nResult != 0, .T. )
   s_Check( 'FError() == nResult               ', FError() == nResult, .T. )

   DirMake( cDir )
   DirMake( cDir + "/sub" )
   s_Check( 'DirRemove( not empty ) != 0       ', DirRemove( cDir ) != 0, .T. )
   s_Check( 'DirRemove( cDir + "/sub" )        ', DirRemove( cDir + "/sub" ), 0 )
   s_Check( 'DirRemove( cDir ) when empty      ', DirRemove( cDir ), 0 )
   s_Check( 'DirRemove( 1 ): expected error    ', s_Fails( {|| DirRemove( 1 ) } ), .T. )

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
