/*
 * $DOC$
 * $NAME$
 * SecondsSleep()
 *
 * $ONELINER$
 * Suspend thread execution for a number of seconds
 *
 * $SYNTAX$
 * SecondsSleep( nSeconds ) --> NIL
 *
 * $ARGUMENTS$
 * `nSeconds`: how long to wait. It can have a fraction: 0.5 is half a second.
 *
 * $RETURNS$
 * `NIL`.
 *
 * $DESCRIPTION$
 * SecondsSleep() stops the thread that calls it. Other threads go on and the
 * processor is free for other programs. 0 or a negative number returns at
 * once.
 *
 * $NOTES$
 * The thread does not read the keyboard while it waits.
 * `Inkey( nSeconds )` waits too, but ends when a key is pressed.
 *
 * `nSeconds` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( Seconds() - nStart, 2 ) >= 0.5 OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Inkey(), MilliSec(), Seconds()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nStart := Seconds()

   SecondsSleep( 0.5 )

   Check( 'Round( Seconds() - nStart, 2 ) >= 0.5 ', Round( Seconds() - nStart, 2 ) >= 0.5, .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
