/*
 * $DOC$
 * $NAME$
 * Days()
 *
 * $ONELINER$
 * Calculate the number of days from elapsed seconds
 *
 * $SYNTAX$
 * Days( nSeconds ) --> nDays
 *
 * $ARGUMENTS$
 * `nSeconds`: a number of seconds.
 *
 * $RETURNS$
 * The number of full days.
 *
 * $DESCRIPTION$
 * A day has 86400 seconds. Days() divides by it and cuts off the rest.
 * TString() shows the rest as a time, so 200000 seconds are 2 days and
 * `TString( 200000 )`.
 *
 * $NOTES$
 * `nSeconds` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Days( 200000 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * SecToTime(), Secs(), TString()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Days( 200000 ) ', Days( 200000 ), 2 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
