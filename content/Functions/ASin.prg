/*
 * $DOC$
 * $NAME$
 * ASin()
 *
 * $ONELINER$
 * Calculate the arc sine in radians
 *
 * $SYNTAX$
 * ASin( nValue ) --> nRadians
 *
 * $ARGUMENTS$
 * `nValue`: a sine, from -1 to 1.
 *
 * $RETURNS$
 * The angle in radians, from -Pi() / 2 to Pi() / 2.
 *
 * $DESCRIPTION$
 * ASin() finds the angle that has the given sine. It is the reverse of
 * Sin(). RToD() turns the result into degrees.
 *
 * $NOTES$
 * A value outside -1 to 1 raises an error.
 *
 * `nValue` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ASin( 0 )                     OK
 * Round( ASin( 0.5 ), 6 )       OK
 * Round( RToD( ASin( 1 ) ), 6 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ACos(), ATan(), RToD(), Sin()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'ASin( 0 )                     ', ASin( 0 ), 0 )
   Check( 'Round( ASin( 0.5 ), 6 )       ', Round( ASin( 0.5 ), 6 ), 0.523599 )
   Check( 'Round( RToD( ASin( 1 ) ), 6 ) ', Round( RToD( ASin( 1 ) ), 6 ), 90 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
