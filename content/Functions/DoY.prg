/*
 * $DOC$
 * $NAME$
 * DoY()
 *
 * $ONELINER$
 * Return the day number of a date in its year
 *
 * $SYNTAX$
 * DoY( [dDate] ) --> nDayOfYear
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The number of the day in its year, from 1 to 366. 0 for an empty date.
 *
 * $DESCRIPTION$
 * DoY() counts from the first of January, which is day 1. The last day of
 * December is 365, or 366 in a leap year.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * DoY( SToD( "20260101" ) ) OK
 * DoY( SToD( "20261102" ) ) OK
 * DoY( SToD( "20241231" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BoY(), Day(), IsLeap(), Week()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'DoY( SToD( "20260101" ) ) ', DoY( SToD( "20260101" ) ), 1 )
   Check( 'DoY( SToD( "20261102" ) ) ', DoY( SToD( "20261102" ) ), 306 )
   Check( 'DoY( SToD( "20241231" ) ) ', DoY( SToD( "20241231" ) ), 366 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
