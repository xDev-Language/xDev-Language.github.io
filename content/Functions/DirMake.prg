/*
 * $DOC$
 * $NAME$
 * DirMake()
 *
 * $ONELINER$
 * Create a directory
 *
 * $SYNTAX$
 * DirMake( cNewDir ) --> nSuccess
 *
 * $ARGUMENTS$
 * `cNewDir`: the name of the directory to create, with or without a path.
 *
 * $RETURNS$
 * 0 when the directory was created. Otherwise the error code of the
 * operating system.
 *
 * $DESCRIPTION$
 * DirMake() creates one directory. The directory above it must already
 * exist, so a path of new directories is created one by one from the top.
 * A name without a path is created in the current directory.
 *
 * DirMake() and MakeDir() are two names of the same function.
 *
 * $NOTES$
 * A directory that already exists is an error, so the result is not 0.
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
 * MakeDir(), DirRemove(), DirChange(), DirExists()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'DirMake( "top/sub" ) without top ', DirMake( "top/sub" ) == 0, .F. )
   Check( 'DirMake( "top" ) == 0            ', DirMake( "top" ) == 0, .T. )
   Check( 'DirMake( "top/sub" ) == 0        ', DirMake( "top/sub" ) == 0, .T. )
   Check( 'DirExists( "top/sub" )           ', DirExists( "top/sub" ), .T. )

   DirRemove( "top/sub" )
   DirRemove( "top" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
