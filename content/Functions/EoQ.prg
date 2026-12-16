/*
 * $DOC$
 * $NAME$
 * EoQ()
 *
 * $ONELINER$
 * Return the date of the last day of a quarter
 *
 * $SYNTAX$
 * EoQ( [dDate] ) --> dEndOfQuarter
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The last day of the quarter of `dDate`. An empty date for an empty date.
 *
 * $DESCRIPTION$
 * EoQ() is the end of the quarter. The quarters end on the last day of
 * March, June, September and December.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * EoQ( SToD( "20261115" ) ) OK
 * EoQ( SToD( "20240210" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BoQ(), EoM(), EoY(), Quarter()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'EoQ( SToD( "20261115" ) ) ', EoQ( SToD( "20261115" ) ), SToD( "20261231" ) )
   Check( 'EoQ( SToD( "20240210" ) ) ', EoQ( SToD( "20240210" ) ), SToD( "20240331" ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
