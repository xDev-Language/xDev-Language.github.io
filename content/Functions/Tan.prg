/*
 * $DOC$
 * $NAME$
 * Tan()
 *
 * $ONELINER$
 * Calculate the tangent of an angle in radians
 *
 * $SYNTAX$
 * Tan( nRadians ) --> nTangent
 *
 * $ARGUMENTS$
 * `nRadians`: the angle in radians.
 *
 * $RETURNS$
 * The tangent, any number.
 *
 * $DESCRIPTION$
 * The tangent is `Sin( nRadians ) / Cos( nRadians )`. DToR() turns degrees
 * into radians: `Tan( DToR( 45 ) )`.
 *
 * The height of a tree is its shadow times the tangent of the angle at
 * which the sun stands.
 *
 * $NOTES$
 * There is no tangent of 90 degrees. Because Pi() is rounded,
 * `Tan( Pi() / 2 )` gives a very large number and not an error.
 *
 * `nRadians` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Tan( 0 )                    OK
 * Round( Tan( Pi() / 4 ), 6 ) OK
 * Round( Tan( Pi() / 9 ), 6 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ATan(), Cos(), Cot(), DToR(), Sin()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Tan( 0 )                    ', Tan( 0 ), 0 )
   Check( 'Round( Tan( Pi() / 4 ), 6 ) ', Round( Tan( Pi() / 4 ), 6 ), 1 )
   Check( 'Round( Tan( Pi() / 9 ), 6 ) ', Round( Tan( Pi() / 9 ), 6 ), 0.36397 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
