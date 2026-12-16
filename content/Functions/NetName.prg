/*
 * $DOC$
 * $NAME$
 * NetName()
 *
 * $ONELINER$
 * Return the name of the computer
 *
 * $SYNTAX$
 * NetName( ) --> cComputerName
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The name of the computer as UTF-8 text, or an empty string when the name
 * cannot be read.
 *
 * $DESCRIPTION$
 * On Windows NetName() returns the computer name of the system. On Linux
 * and other systems it returns the host name.
 *
 * Use NetName() to tell apart the computers that share data or write into
 * the same log.
 *
 * $NOTES$
 * NetName() never raises an error. When the system does not give the name,
 * the result is an empty string.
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
 * OS(), GetEnv()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'ValType( NetName() )              ', ValType( NetName() ), "C" )
   s_Check( 'NetName() == NetName()            ', NetName() == NetName(), .T. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
