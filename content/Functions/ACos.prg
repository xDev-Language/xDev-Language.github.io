/*
 * $DOC$
 * $NAME$
 * ACos()
 *
 * $ONELINER$
 * Calculate the arc cosine in radians
 *
 * $SYNTAX$
 * ACos( nValue ) --> nRadians
 *
 * $ARGUMENTS$
 * `nValue`: a cosine, from -1 to 1.
 *
 * $RETURNS$
 * The angle in radians, from 0 to Pi().
 *
 * $DESCRIPTION$
 * ACos() finds the angle that has the given cosine. It is the reverse of
 * Cos(). RToD() turns the result into degrees.
 *
 * $NOTES$
 * A value outside -1 to 1 raises an error.
 *
 * `nValue` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ACos( 1 )                       OK
 * Round( ACos( 0.7 ), 6 )         OK
 * Round( RToD( ACos( 0.5 ) ), 6 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ASin(), ATan(), Cos(), RToD()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'ACos( 1 )                       ', ACos( 1 ), 0 )
   Check( 'Round( ACos( 0.7 ), 6 )         ', Round( ACos( 0.7 ), 6 ), 0.795399 )
   Check( 'Round( RToD( ACos( 0.5 ) ), 6 ) ', Round( RToD( ACos( 0.5 ) ), 6 ), 60 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
