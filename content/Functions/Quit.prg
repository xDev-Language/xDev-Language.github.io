/*
 * $DOC$
 * $NAME$
 * Quit()
 *
 * $ONELINER$
 * End the program
 *
 * $SYNTAX$
 * Quit( ) --> NIL
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * Quit() does not return.
 *
 * $DESCRIPTION$
 * Quit() ends the program from any place, also from a function called
 * deep inside other functions. The commands QUIT and CANCEL call Quit().
 * With SET CANCEL ON the key Alt+C ends the program the same way when the
 * keyboard is read.
 *
 * The code that runs stops at once. The statements after the call are not
 * executed and the functions that are running do not return. A RECOVER of
 * BEGIN SEQUENCE does not catch Quit(), and the ErrorBlock() is not
 * called.
 *
 * Then the program ends as after the last statement of Main():
 *
 * - the EXIT procedures run,
 * - the static variables are released,
 * - the runtime closes what it keeps open and the screen driver ends.
 *
 * The exit code of the program is the value set by ErrorLevel(), 0 when it
 * was never set. A runtime error in an EXIT procedure is reported and
 * makes the exit code 1.
 *
 * $NOTES$
 * Quit() raises no error. It has no arguments.
 *
 * Quit() inside an EXIT procedure does not start the end of the program a
 * second time.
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
 * ErrorLevel(), Run(), ErrorBlock(), Break()
 *
 * $DOCEND$
 */

STATIC s_lQuit := .F.

PROCEDURE Main()

   s_Check( 'ErrorLevel() before Quit()        ', ErrorLevel(), 0 )

   s_lQuit := .T.
   QOut( "Quit() ends the program now" )

   // The program ends with the exit code 0 of ErrorLevel()
   Quit()

RETURN

// The EXIT procedure runs after Quit()
EXIT PROCEDURE s_AfterQuit()

   s_Check( 'EXIT procedure after Quit()       ', s_lQuit, .T. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
