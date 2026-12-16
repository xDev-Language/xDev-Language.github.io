/*
 * $DOC$
 * $NAME$
 * ATan()
 *
 * $ONELINER$
 * Calculate the arc tangent in radians
 *
 * $SYNTAX$
 * ATan( nValue ) --> nRadians
 *
 * $ARGUMENTS$
 * `nValue`: a tangent, any number.
 *
 * $RETURNS$
 * The angle in radians, between -Pi() / 2 and Pi() / 2.
 *
 * $DESCRIPTION$
 * ATan() finds the angle that has the given tangent. It is the reverse of
 * Tan(). RToD() turns the result into degrees.
 *
 * $NOTES$
 * For the angle of a point use Atn2(). It knows all four quarters of the
 * circle and works also when x is 0.
 *
 * `nValue` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ATan( 0 )                     OK
 * Round( ATan( Pi() / 4 ), 6 )  OK
 * Round( RToD( ATan( 1 ) ), 6 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ACos(), ASin(), Atn2(), RToD(), Tan()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'ATan( 0 )                     ', ATan( 0 ), 0 )
   Check( 'Round( ATan( Pi() / 4 ), 6 )  ', Round( ATan( Pi() / 4 ), 6 ), 0.665774 )
   Check( 'Round( RToD( ATan( 1 ) ), 6 ) ', Round( RToD( ATan( 1 ) ), 6 ), 45 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
