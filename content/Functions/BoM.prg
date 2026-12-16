/*
 * $DOC$
 * $NAME$
 * BoM()
 *
 * $ONELINER$
 * Return the date of the first day of a month
 *
 * $SYNTAX$
 * BoM( [dDate] ) --> dFirstDayOfMonth
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The first day of the month of `dDate`. An empty date for an empty date.
 *
 * $DESCRIPTION$
 * BoM() is the beginning of the month. Together with EoM() it gives the
 * range for a monthly report. `BoM( BoM() - 1 )` is the first day of the
 * last month.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * BoM( SToD( "20261115" ) ) OK
 * BoM()                     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BoQ(), BoY(), EoM()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'BoM( SToD( "20261115" ) ) ', BoM( SToD( "20261115" ) ), SToD( "20261101" ) )
   Check( 'BoM()                     ', BoM(), BoM( Date() ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
