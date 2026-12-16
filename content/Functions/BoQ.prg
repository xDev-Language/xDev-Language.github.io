/*
 * $DOC$
 * $NAME$
 * BoQ()
 *
 * $ONELINER$
 * Return the date of the first day of a quarter
 *
 * $SYNTAX$
 * BoQ( [dDate] ) --> dFirstDayOfQuarter
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The first day of the quarter of `dDate`. An empty date for an empty date.
 *
 * $DESCRIPTION$
 * BoQ() is the beginning of the quarter. The quarters begin on the first of
 * January, April, July and October.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * BoQ( SToD( "20261115" ) ) OK
 * BoQ( SToD( "20260331" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BoM(), BoY(), EoQ(), Quarter()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'BoQ( SToD( "20261115" ) ) ', BoQ( SToD( "20261115" ) ), SToD( "20261001" ) )
   Check( 'BoQ( SToD( "20260331" ) ) ', BoQ( SToD( "20260331" ) ), SToD( "20260101" ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
