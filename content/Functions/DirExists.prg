/*
 * $DOC$
 * $NAME$
 * DirExists()
 *
 * $ONELINER$
 * Check whether a directory exists
 *
 * $SYNTAX$
 * DirExists( cDirName ) --> lExists
 *
 * $ARGUMENTS$
 * `cDirName`: the name of the directory, with or without a path.
 *
 * $RETURNS$
 * .T. when `cDirName` is an existing directory. Otherwise .F.
 *
 * $DESCRIPTION$
 * DirExists() asks the operating system about `cDirName`. A name without a
 * path is looked up in the current directory.
 *
 * Only a directory gives .T. A file with the same name gives .F. A missing
 * name and an empty string also give .F.
 *
 * $NOTES$
 * DirExists() sets FError(). It is 0 when the name exists, as a file or as
 * a directory. Otherwise it is the error code of the operating system.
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
 * DirBuild(), DirMake(), DirRemove(), DirChange(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_test_dir"
   LOCAL cFile := "xdev_doc_test_file.txt"

   FClose( FCreate( cFile ) )

   s_Check( 'DirExists( "." )                  ', DirExists( "." ), .T. )
   s_Check( 'DirExists( "" )                   ', DirExists( "" ), .F. )
   s_Check( 'DirExists( cDir ) before DirMake  ', DirExists( cDir ), .F. )
   DirMake( cDir )
   s_Check( 'DirExists( cDir ) after DirMake   ', DirExists( cDir ), .T. )
   s_Check( 'DirExists( cFile ) for a file     ', DirExists( cFile ), .F. )
   s_Check( 'DirExists( 1 ): expected error    ', s_Fails( {|| DirExists( 1 ) } ), .T. )

   DirRemove( cDir )
   FErase( cFile )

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
