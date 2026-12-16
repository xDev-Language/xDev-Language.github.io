/*
 * $DOC$
 * $NAME$
 * Atn2()
 *
 * $ONELINER$
 * Calculate the arc tangent from Cartesian coordinates
 *
 * $SYNTAX$
 * Atn2( nY, nX ) --> nRadians
 *
 * $ARGUMENTS$
 * `nY`: the y of the point.
 *
 * `nX`: the x of the point.
 *
 * $RETURNS$
 * The angle in radians, from -Pi() to Pi().
 *
 * $DESCRIPTION$
 * Atn2() gives the angle between the x axis and the line from `0, 0` to the
 * point. The signs of both values tell the quarter of the circle, so
 * `Atn2( 1, -1 )` is 135 degrees. RToD() turns the result into degrees.
 *
 * $NOTES$
 * The y comes first, then the x.
 *
 * `Atn2( 0, 0 )` is 0.
 *
 * An argument that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( RToD( Atn2( nY, nX ) ), 6 ) OK
 * Atn2( 0, 1 )                       OK
 * Round( RToD( Atn2( 1, 0 ) ), 6 )   OK
 * Round( RToD( Atn2( 1, -1 ) ), 6 )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ATan(), Cos(), RToD(), Sin()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nY := Sin( DToR( 30 ) )
   LOCAL nX := Cos( DToR( 30 ) )

   Check( 'Round( RToD( Atn2( nY, nX ) ), 6 ) ', Round( RToD( Atn2( nY, nX ) ), 6 ), 30 )
   Check( 'Atn2( 0, 1 )                       ', Atn2( 0, 1 ), 0 )
   Check( 'Round( RToD( Atn2( 1, 0 ) ), 6 )   ', Round( RToD( Atn2( 1, 0 ) ), 6 ), 90 )
   Check( 'Round( RToD( Atn2( 1, -1 ) ), 6 )  ', Round( RToD( Atn2( 1, -1 ) ), 6 ), 135 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
