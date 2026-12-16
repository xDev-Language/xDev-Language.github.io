/*
 * $DOC$
 * $NAME$
 * Sin()
 *
 * $ONELINER$
 * Calculate the sine of an angle in radians
 *
 * $SYNTAX$
 * Sin( nRadians ) --> nSine
 *
 * $ARGUMENTS$
 * `nRadians`: the angle in radians.
 *
 * $RETURNS$
 * The sine, from -1 to 1.
 *
 * $DESCRIPTION$
 * Sin() works in radians. DToR() turns degrees into radians:
 * `Sin( DToR( 30 ) )`.
 *
 * On a circle with the radius `nR` the x of the point at an angle is
 * `nR * Cos( nRadians )` and the y is `nR * Sin( nRadians )`.
 *
 * $NOTES$
 * The result is a floating point number, so `Sin( Pi() )` is not exactly 0.
 * Compare after Round().
 *
 * `nRadians` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Sin( 0 )                      OK
 * Round( Sin( Pi() / 4 ), 6 )   OK
 * Sin( Pi() / 2 )               OK
 * Round( Sin( DToR( 30 ) ), 6 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ASin(), Cos(), DToR(), Pi(), Tan()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Sin( 0 )                      ', Sin( 0 ), 0 )
   Check( 'Round( Sin( Pi() / 4 ), 6 )   ', Round( Sin( Pi() / 4 ), 6 ), 0.707107 )
   Check( 'Sin( Pi() / 2 )               ', Sin( Pi() / 2 ), 1 )
   Check( 'Round( Sin( DToR( 30 ) ), 6 ) ', Round( Sin( DToR( 30 ) ), 6 ), 0.5 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
