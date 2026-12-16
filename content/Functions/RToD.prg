/*
 * $DOC$
 * $NAME$
 * RToD()
 *
 * $ONELINER$
 * Convert radians to degrees
 *
 * $SYNTAX$
 * RToD( nRadians ) --> nDegrees
 *
 * $ARGUMENTS$
 * `nRadians`: the angle in radians.
 *
 * $RETURNS$
 * The angle in degrees.
 *
 * $DESCRIPTION$
 * RToD() calculates `nRadians * 180 / Pi()`. Use it to show the results of
 * ACos(), ASin(), ATan() and Atn2(), which are in radians.
 *
 * RToD() is the reverse of DToR().
 *
 * $NOTES$
 * The result is not brought into 0 to 360: `RToD( 4 * Pi() )` is 720.
 *
 * `nRadians` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * RToD( 0 )        OK
 * RToD( Pi() )     OK
 * RToD( 2 * Pi() ) OK
 * RToD( -Pi() )    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Atn2(), DToR(), Pi()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'RToD( 0 )        ', RToD( 0 ), 0 )
   Check( 'RToD( Pi() )     ', RToD( Pi() ), 180 )
   Check( 'RToD( 2 * Pi() ) ', RToD( 2 * Pi() ), 360 )
   Check( 'RToD( -Pi() )    ', RToD( -Pi() ), -180 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
