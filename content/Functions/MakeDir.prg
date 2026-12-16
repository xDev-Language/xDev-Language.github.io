/*
 * $DOC$
 * $NAME$
 * MakeDir()
 *
 * $ONELINER$
 * Create a directory
 *
 * $SYNTAX$
 * MakeDir( cNewDir ) --> nSuccess
 *
 * $ARGUMENTS$
 * `cNewDir`: the name of the directory to create, with or without a path.
 *
 * $RETURNS$
 * 0 when the directory was created. Otherwise the error code of the
 * operating system.
 *
 * $DESCRIPTION$
 * MakeDir() creates one directory. The directory above it must already
 * exist. A name without a path is created in the current directory.
 *
 * MakeDir() and DirMake() are two names of the same function.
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
 * DirMake(), DirRemove(), DirChange(), DirExists()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'MakeDir( "newdir" ) == 0     ', MakeDir( "newdir" ) == 0, .T. )
   Check( 'DirExists( "newdir" )        ', DirExists( "newdir" ), .T. )
   Check( 'The second MakeDir() fails   ', MakeDir( "newdir" ) == 0, .F. )
   Check( 'DirRemove( "newdir" ) == 0   ', DirRemove( "newdir" ) == 0, .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
