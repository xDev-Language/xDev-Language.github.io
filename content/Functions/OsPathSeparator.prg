/*
 * $DOC$
 * $NAME$
 * OsPathSeparator()
 *
 * $ONELINER$
 * Return the character that separates directories in a path
 *
 * $SYNTAX$
 * OsPathSeparator( ) --> cSeparator
 *
 * $ARGUMENTS$
 * None. Arguments are ignored.
 *
 * $RETURNS$
 * One character: "\" on Windows and "/" on Linux.
 *
 * $DESCRIPTION$
 * OsPathSeparator() gives the separator the system writes between
 * directories. Use it to build a path that works on the system the program
 * runs on, for example Cwd() + "data" + OsPathSeparator() + "report.txt".
 *
 * The value is fixed when the xDev runtime is built for a system. It is the
 * separator that Cwd() puts at the end of the path and the one that
 * DirSepToOS() writes.
 *
 * To test whether a character delimits a part of a path, use
 * OsPathDelimiters(). On Windows it also lists "/" and ":".
 *
 * $NOTES$
 * OsPathSeparator() does not change FError().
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
 * PS(), OsPathDelimiters(), OsDriveSeparator(), OsPathListSeparator(), DirSepToOS(), Cwd(), OS()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lWindows := OS() == "Windows"

   s_Check( 'ValType( OsPathSeparator() )      ', ValType( OsPathSeparator() ), "C" )
   s_Check( 'Len( OsPathSeparator() )          ', Len( OsPathSeparator() ), 1 )
   s_Check( 'OsPathSeparator() for this system ', OsPathSeparator(), IIF( lWindows, "\", "/" ) )
   s_Check( 'it is one of OsPathDelimiters()   ', OsPathSeparator() $ OsPathDelimiters(), .T. )
   s_Check( 'Cwd() ends with it                ', Right( Cwd(), 1 ), OsPathSeparator() )
   s_Check( 'DirSepToOS( "/" ) gives it        ', DirSepToOS( "/" ), OsPathSeparator() )
   s_Check( 'DirSepToOS( "\" ) gives it        ', DirSepToOS( "\" ), OsPathSeparator() )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
