/*
 * $DOC$
 * $NAME$
 * CurDir()
 *
 * $ONELINER$
 * Return the name of the current directory
 *
 * $SYNTAX$
 * CurDir( [cDrive] ) --> cDirectory
 *
 * $ARGUMENTS$
 * `cDrive`: (Windows only) the drive letter. Only the first character
 * counts. When it is omitted or does not start with a letter, the current
 * drive is used.
 *
 * $RETURNS$
 * The current directory, without the drive, without the separator at the
 * start and without the separator at the end.
 *
 * $DESCRIPTION$
 * When the current directory is "/home/user/data", CurDir() returns
 * "home/user/data". On Windows, for "C:\Data\Work" it returns "Data\Work".
 *
 * The root directory gives an empty string.
 *
 * On Linux there are no drives, so `cDrive` is ignored.
 *
 * $NOTES$
 * When the operating system cannot give the directory, for example for a
 * drive that does not exist, CurDir() returns an empty string.
 *
 * `cDrive` that is not a string raises an argument error.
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
 * DirName(), DirChange(), DirExists()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_test_dir"

   DirMake( cDir )
   DirChange( cDir )

   s_Check( 'ValType( CurDir() )               ', ValType( CurDir() ), "C" )
   s_Check( 'Right( CurDir(), Len( cDir ) )    ', Right( CurDir(), Len( cDir ) ), cDir )
   s_Check( 'Left( CurDir(), 1 ) == "/"        ', Left( CurDir(), 1 ) == "/", .F. )
   s_Check( 'Left( CurDir(), 1 ) == "\"        ', Left( CurDir(), 1 ) == "\", .F. )
   s_Check( 'CurDir( 1 ): expected error       ', s_Fails( {|| CurDir( 1 ) } ), .T. )

   DirChange( ".." )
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
