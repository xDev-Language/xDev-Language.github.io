/*
 * $DOC$
 * $NAME$
 * Quarter()
 *
 * $ONELINER$
 * Return the quarter a date belongs to
 *
 * $SYNTAX$
 * Quarter( [dDate] ) --> nQuarter
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The quarter, from 1 to 4. 0 for an empty date.
 *
 * $DESCRIPTION$
 * A quarter has three months. January, February and March are the first one.
 * BoQ() and EoQ() give its first and last day.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Quarter( SToD( "20260331" ) ) OK
 * Quarter( SToD( "20261102" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BoQ(), EoQ(), Month()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Quarter( SToD( "20260331" ) ) ', Quarter( SToD( "20260331" ) ), 1 )
   Check( 'Quarter( SToD( "20261102" ) ) ', Quarter( SToD( "20261102" ) ), 4 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
