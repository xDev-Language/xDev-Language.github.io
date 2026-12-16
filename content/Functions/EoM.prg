/*
 * $DOC$
 * $NAME$
 * EoM()
 *
 * $ONELINER$
 * Return the date of the last day of a month
 *
 * $SYNTAX$
 * EoM( [dDate] ) --> dLastDayOfMonth
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The last day of the month of `dDate`. An empty date for an empty date.
 *
 * $DESCRIPTION$
 * EoM() is the end of the month. It knows the length of each month and the
 * leap years. `EoM() + 1` is the first day of the next month.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * EoM( SToD( "20261115" ) ) OK
 * EoM( SToD( "20240210" ) ) OK
 * EoM( SToD( "20260210" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BoM(), EoQ(), EoY(), LastDayOM()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'EoM( SToD( "20261115" ) ) ', EoM( SToD( "20261115" ) ), SToD( "20261130" ) )
   Check( 'EoM( SToD( "20240210" ) ) ', EoM( SToD( "20240210" ) ), SToD( "20240229" ) )
   Check( 'EoM( SToD( "20260210" ) ) ', EoM( SToD( "20260210" ) ), SToD( "20260228" ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
