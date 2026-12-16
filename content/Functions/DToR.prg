/*
 * $DOC$
 * $NAME$
 * DToR()
 *
 * $ONELINER$
 * Convert degrees to radians
 *
 * $SYNTAX$
 * DToR( nDegrees ) --> nRadians
 *
 * $ARGUMENTS$
 * `nDegrees`: the angle in degrees.
 *
 * $RETURNS$
 * The angle in radians.
 *
 * $DESCRIPTION$
 * DToR() calculates `nDegrees * Pi() / 180`. Sin(), Cos(), Tan() and Cot()
 * take radians, so write `Sin( DToR( 30 ) )` for an angle in degrees.
 *
 * DToR() is the reverse of RToD().
 *
 * $NOTES$
 * `nDegrees` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * DToR( 0 )                OK
 * Round( DToR( 180 ), 6 )  OK
 * Round( DToR( 360 ), 6 )  OK
 * Round( DToR( -180 ), 6 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Cos(), Pi(), RToD(), Sin(), Tan()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'DToR( 0 )                ', DToR( 0 ), 0 )
   Check( 'Round( DToR( 180 ), 6 )  ', Round( DToR( 180 ), 6 ), 3.141593 )
   Check( 'Round( DToR( 360 ), 6 )  ', Round( DToR( 360 ), 6 ), 6.283185 )
   Check( 'Round( DToR( -180 ), 6 ) ', Round( DToR( -180 ), 6 ), -3.141593 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
