/*
 * $DOC$
 * $NAME$
 * PS()
 *
 * $ONELINER$
 * Return the character that separates directories in a path
 *
 * $SYNTAX$
 * PS( ) --> cSeparator
 *
 * $ARGUMENTS$
 * None. Arguments are ignored.
 *
 * $RETURNS$
 * One character: "\" on Windows and "/" on Linux.
 *
 * $DESCRIPTION$
 * PS() is a short name of OsPathSeparator(). Both return the same
 * character, the separator the system writes between directories. The
 * short name keeps a path built in code readable, for example
 * Cwd() + "data" + PS() + "report.txt".
 *
 * The value is fixed when the xDev runtime is built for a system.
 *
 * $NOTES$
 * PS() never raises an error and does not change FError().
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
 * OsPathSeparator(), OsPathDelimiters(), OsDriveSeparator(), DirSepToOS(), Cwd(), OS()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lWindows := OS() == "Windows"

   s_Check( 'PS() is OsPathSeparator()      ', PS(), OsPathSeparator() )
   s_Check( 'PS() for this system           ', PS(), IIF( lWindows, "\", "/" ) )
   s_Check( 'Len( PS() )                    ', Len( PS() ), 1 )
   s_Check( 'Cwd() ends with PS()           ', Right( Cwd(), 1 ), PS() )
   s_Check( 'PS( "x" ) ignores the argument ', PS( "x" ), OsPathSeparator() )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
