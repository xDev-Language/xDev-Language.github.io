/*
 * $DOC$
 * $NAME$
 * UserName()
 *
 * $ONELINER$
 * Return the name of the user who runs the program
 *
 * $SYNTAX$
 * UserName( ) --> cUserName
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The name of the user as UTF-8 text, or an empty string when the system
 * does not give the name.
 *
 * $DESCRIPTION$
 * UserName() asks the operating system for the name of the user the
 * program runs as. It does not read the environment, so a changed
 * variable such as USERNAME or USER does not change the result.
 *
 * On Windows it returns the logon name of the user of the program. On
 * Linux it returns the login name of the effective user ID from the user
 * database of the system. A program started with the rights of another
 * user gets the name of that user.
 *
 * $NOTES$
 * UserName() never raises an error. When the system does not give the
 * name, the result is an empty string. On Windows a name longer than 256
 * characters also gives an empty string.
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
 * NetName(), GetEnv(), OS()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'ValType( UserName() )             ', ValType( UserName() ), "C" )
   s_Check( 'UserName() == UserName()          ', UserName() == UserName(), .T. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
