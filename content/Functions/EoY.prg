/*
 * $DOC$
 * $NAME$
 * EoY()
 *
 * $ONELINER$
 * Return the date of the last day of a year
 *
 * $SYNTAX$
 * EoY( [dDate] ) --> dLastDayOfYear
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The last day of December of the year of `dDate`. An empty date for an
 * empty date.
 *
 * $DESCRIPTION$
 * EoY() is the end of the year. `EoY() - Date()` is the number of days left
 * in this year.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * EoY( SToD( "20261115" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BoY(), EoM(), EoQ()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'EoY( SToD( "20261115" ) ) ', EoY( SToD( "20261115" ) ), SToD( "20261231" ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
