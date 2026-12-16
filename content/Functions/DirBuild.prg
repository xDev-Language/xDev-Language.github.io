/*
 * $DOC$
 * $NAME$
 * DirBuild()
 *
 * $ONELINER$
 * Create a directory together with all missing parent directories
 *
 * $SYNTAX$
 * DirBuild( cDirName ) --> lSuccess
 *
 * $ARGUMENTS$
 * `cDirName`: the name of the directory to create, with or without a path.
 *
 * $RETURNS$
 * .T. when the directory exists at the end. Otherwise .F.
 *
 * $DESCRIPTION$
 * DirBuild() creates every missing directory of the path, from the top
 * down. `DirBuild( "a/b/c" )` creates "a", then "a/b", then "a/b/c". A name
 * without a path is created in the current directory.
 *
 * A directory that already exists is not an error. DirBuild() returns .T.
 * and FError() is 0.
 *
 * Separators at the end of `cDirName` are ignored. On Windows both "/" and
 * "\" separate the directories. On Linux only "/" does.
 *
 * $NOTES$
 * When `cDirName` is an existing file, DirBuild() returns .F. and FError()
 * is 5.
 *
 * When a step fails, DirBuild() stops and returns .F. FError() holds the
 * error code of the operating system. Directories created before the
 * failing step stay.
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
 * DirMake(), MakeDir(), DirExists(), DirRemove(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_test_dir"
   LOCAL cFile := "xdev_doc_test_file.txt"

   FClose( FCreate( cFile ) )

   s_Check( 'DirBuild( cDir + "/a/b" )         ', DirBuild( cDir + "/a/b" ), .T. )
   s_Check( 'DirExists( cDir + "/a" )          ', DirExists( cDir + "/a" ), .T. )
   s_Check( 'DirExists( cDir + "/a/b" )        ', DirExists( cDir + "/a/b" ), .T. )
   s_Check( 'DirBuild( cDir + "/a/b" ) again   ', DirBuild( cDir + "/a/b" ), .T. )
   s_Check( 'FError() after it                 ', FError(), 0 )
   s_Check( 'DirBuild( cDir + "/c/" )          ', DirBuild( cDir + "/c/" ), .T. )
   s_Check( 'DirExists( cDir + "/c" )          ', DirExists( cDir + "/c" ), .T. )
   s_Check( 'DirBuild( cFile ) for a file      ', DirBuild( cFile ), .F. )
   s_Check( 'FError() after it                 ', FError(), 5 )
   s_Check( 'DirBuild( 1 ): expected error     ', s_Fails( {|| DirBuild( 1 ) } ), .T. )

   DirRemove( cDir + "/a/b" )
   DirRemove( cDir + "/a" )
   DirRemove( cDir + "/c" )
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
