/*
 * $DOC$
 * $NAME$
 * CosH()
 *
 * $ONELINER$
 * Calculate the hyperbolic cosine
 *
 * $SYNTAX$
 * CosH( nValue ) --> nHyperbolicCosine
 *
 * $ARGUMENTS$
 * `nValue`: any number.
 *
 * $RETURNS$
 * The hyperbolic cosine, 1 or more.
 *
 * $DESCRIPTION$
 * CosH() calculates `( Exp( nValue ) + Exp( -nValue ) ) / 2`. A chain that
 * hangs on two points has this shape.
 *
 * `CosH( -nValue )` is the same as `CosH( nValue )`.
 *
 * $NOTES$
 * A result too large for a number, from about 711 up, raises an error.
 *
 * `nValue` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CosH( 0 )               OK
 * Round( CosH( 1 ), 6 )   OK
 * CosH( -2 ) == CosH( 2 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Exp(), SinH(), TanH()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CosH( 0 )               ', CosH( 0 ), 1 )
   Check( 'Round( CosH( 1 ), 6 )   ', Round( CosH( 1 ), 6 ), 1.543081 )
   Check( 'CosH( -2 ) == CosH( 2 ) ', CosH( -2 ) == CosH( 2 ), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
