/*
 * $DOC$
 * $NAME$
 * BoY()
 *
 * $ONELINER$
 * Return the date of the first day of a year
 *
 * $SYNTAX$
 * BoY( [dDate] ) --> dFirstDayOfYear
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The first of January of the year of `dDate`. An empty date for an empty
 * date.
 *
 * $DESCRIPTION$
 * BoY() is the beginning of the year. `Date() - BoY()` is the number of days
 * since the first of January.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * BoY( SToD( "20261115" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BoM(), BoQ(), DoY(), EoY()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'BoY( SToD( "20261115" ) ) ', BoY( SToD( "20261115" ) ), SToD( "20260101" ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
