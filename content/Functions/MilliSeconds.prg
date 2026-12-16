/*
 * $DOC$
 * $NAME$
 * MilliSeconds()
 *
 * $ONELINER$
 * Return the current UTC time as a Julian timestamp in milliseconds
 *
 * $SYNTAX$
 * MilliSeconds( ) --> nMilliSeconds
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The current time as a whole number of milliseconds.
 *
 * $DESCRIPTION$
 * MilliSeconds() measures how long something takes: keep the value before
 * and subtract it from the value after. Unlike Seconds() it does not go back
 * to 0 at midnight.
 *
 * The number is the Julian day times 86400000 plus the milliseconds since
 * midnight. The time is UTC, so it does not jump when summer time begins.
 *
 * $NOTES$
 * A change of the system clock changes the value.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ValType( nStart )             OK
 * nStart > 0                    OK
 * MilliSec( 50 )                OK
 * MilliSeconds() - nStart >= 50 OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * MilliSec(), Seconds(), SecondsCPU()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nStart := MilliSeconds()

   Check( 'ValType( nStart )             ', ValType( nStart ), "N" )
   Check( 'nStart > 0                    ', nStart > 0, .T. )
   Check( 'MilliSec( 50 )                ', MilliSec( 50 ), "" )
   Check( 'MilliSeconds() - nStart >= 50 ', MilliSeconds() - nStart >= 50, .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
