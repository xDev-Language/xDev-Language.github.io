/*
 * $DOC$
 * $NAME$
 * Cot()
 *
 * $ONELINER$
 * Calculate the cotangent
 *
 * $SYNTAX$
 * Cot( nAngle ) --> nCotangent
 *
 * $ARGUMENTS$
 * `nAngle`: the angle in radians.
 *
 * $RETURNS$
 * The cotangent, any number.
 *
 * $DESCRIPTION$
 * The cotangent is `1 / Tan( nAngle )`. DToR() turns degrees into radians.
 *
 * $NOTES$
 * `Cot( 0 )` raises an error, because the result would be infinite.
 *
 * `nAngle` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( Cot( Pi() / 4 ), 6 ) OK
 * Round( Cot( Pi() / 2 ), 6 ) OK
 * Round( Cot( Pi() / 9 ), 6 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DToR(), Pi(), Tan()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Round( Cot( Pi() / 4 ), 6 ) ', Round( Cot( Pi() / 4 ), 6 ), 1 )
   Check( 'Round( Cot( Pi() / 2 ), 6 ) ', Round( Cot( Pi() / 2 ), 6 ), 0 )
   Check( 'Round( Cot( Pi() / 9 ), 6 ) ', Round( Cot( Pi() / 9 ), 6 ), 2.747477 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
