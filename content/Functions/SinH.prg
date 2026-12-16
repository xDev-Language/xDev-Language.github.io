/*
 * $DOC$
 * $NAME$
 * SinH()
 *
 * $ONELINER$
 * Calculate the hyperbolic sine
 *
 * $SYNTAX$
 * SinH( nValue ) --> nHyperbolicSine
 *
 * $ARGUMENTS$
 * `nValue`: any number.
 *
 * $RETURNS$
 * The hyperbolic sine, any number.
 *
 * $DESCRIPTION$
 * SinH() calculates `( Exp( nValue ) - Exp( -nValue ) ) / 2`.
 *
 * `SinH( -nValue )` is the same as `-SinH( nValue )`.
 *
 * $NOTES$
 * A result too large for a number, from about 711 up, raises an error.
 *
 * `nValue` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * SinH( 0 )                OK
 * Round( SinH( 1 ), 6 )    OK
 * SinH( -1 ) == -SinH( 1 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CosH(), Exp(), TanH()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'SinH( 0 )                ', SinH( 0 ), 0 )
   Check( 'Round( SinH( 1 ), 6 )    ', Round( SinH( 1 ), 6 ), 1.175201 )
   Check( 'SinH( -1 ) == -SinH( 1 ) ', SinH( -1 ) == -SinH( 1 ), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
