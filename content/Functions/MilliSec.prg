/*
 * $DOC$
 * $NAME$
 * MilliSec()
 *
 * $ONELINER$
 * Define a time delay in milliseconds
 *
 * $SYNTAX$
 * MilliSec( nMilliSeconds ) --> cNull
 *
 * $ARGUMENTS$
 * `nMilliSeconds`: how long to wait. 1000 is one second.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * MilliSec() stops the program for a moment. The processor is free for other
 * programs during that time. 0 or a negative number returns at once.
 *
 * $NOTES$
 * The wait can be a little longer, because the system wakes the program at
 * its own pace.
 *
 * The program does not read the keyboard while it waits. `Inkey( nSeconds )`
 * waits too, but ends when a key is pressed.
 *
 * `nMilliSeconds` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( Seconds() - nStart, 2 ) >= 0.2 OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Inkey(), MilliSeconds(), SecondsSleep()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nStart := Seconds()

   MilliSec( 200 )

   Check( 'Round( Seconds() - nStart, 2 ) >= 0.2 ', Round( Seconds() - nStart, 2 ) >= 0.2, .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
