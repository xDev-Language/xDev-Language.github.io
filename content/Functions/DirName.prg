/*
 * $DOC$
 * $NAME$
 * DirName()
 *
 * $ONELINER$
 * Return the current directory
 *
 * $SYNTAX$
 * DirName( [cDrive] ) --> cDirectory
 *
 * $ARGUMENTS$
 * `cDrive`: the letter of a drive, such as `"C"` or `"C:"`. Without it the
 * current drive.
 *
 * $RETURNS$
 * The current folder with its full path. An empty string on an error.
 *
 * $DESCRIPTION$
 * File names without a path are looked for in the current folder. DirName()
 * tells which one it is. CurDir() gives it without the drive.
 *
 * The folder of the program can be another one. ExeName() shows it.
 *
 * $NOTES$
 * Linux has no drives, so any letter gives the current folder.
 *
 * `cDrive` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Len( DirName() ) > 0         OK
 * DirName() == TrueName( "." ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CurDir(), ExeName(), TrueName()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Len( DirName() ) > 0         ', Len( DirName() ) > 0, .T. )
   Check( 'DirName() == TrueName( "." ) ', DirName() == TrueName( "." ), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
