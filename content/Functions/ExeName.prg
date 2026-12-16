/*
 * $DOC$
 * $NAME$
 * ExeName()
 *
 * $ONELINER$
 * Return the executable file name of the application
 *
 * $SYNTAX$
 * ExeName( ) --> cExeFileName
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The name of the running program with its full path.
 *
 * $DESCRIPTION$
 * ExeName() helps to find files that lie next to the program, whatever the
 * current folder is. On Windows the folder of the program is
 * `BeforAtNum( "\", ExeName() )`.
 *
 * $NOTES$
 * On Windows the path has `\`, on Linux `/`.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Len( ExeName() ) > 0 OK
 * File( ExeName() )    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BeforAtNum(), DirName(), File()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Len( ExeName() ) > 0 ', Len( ExeName() ) > 0, .T. )
   Check( 'File( ExeName() )    ', File( ExeName() ), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
