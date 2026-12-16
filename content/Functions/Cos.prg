/*
 * $DOC$
 * $NAME$
 * Cos()
 *
 * $ONELINER$
 * Calculate the cosine of an angle in radians
 *
 * $SYNTAX$
 * Cos( nRadians ) --> nCosine
 *
 * $ARGUMENTS$
 * `nRadians`: the angle in radians.
 *
 * $RETURNS$
 * The cosine, from -1 to 1.
 *
 * $DESCRIPTION$
 * Cos() works in radians. DToR() turns degrees into radians:
 * `Cos( DToR( 60 ) )`.
 *
 * On a circle with the radius `nR` the x of the point at an angle is
 * `nR * Cos( nRadians )` and the y is `nR * Sin( nRadians )`.
 *
 * $NOTES$
 * The result is a floating point number, so `Cos( Pi() / 2 )` is not
 * exactly 0. Compare after Round().
 *
 * `nRadians` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Cos( 0 )                      OK
 * Round( Cos( Pi() / 4 ), 6 )   OK
 * Round( Cos( Pi() / 2 ), 6 )   OK
 * Round( Cos( DToR( 60 ) ), 6 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ACos(), DToR(), Pi(), Sin(), Tan()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Cos( 0 )                      ', Cos( 0 ), 1 )
   Check( 'Round( Cos( Pi() / 4 ), 6 )   ', Round( Cos( Pi() / 4 ), 6 ), 0.707107 )
   Check( 'Round( Cos( Pi() / 2 ), 6 )   ', Round( Cos( Pi() / 2 ), 6 ), 0 )
   Check( 'Round( Cos( DToR( 60 ) ), 6 ) ', Round( Cos( DToR( 60 ) ), 6 ), 0.5 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
