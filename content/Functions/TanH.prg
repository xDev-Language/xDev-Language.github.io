/*
 * $DOC$
 * $NAME$
 * TanH()
 *
 * $ONELINER$
 * Calculate the hyperbolic tangent
 *
 * $SYNTAX$
 * TanH( nValue ) --> nHyperbolicTangent
 *
 * $ARGUMENTS$
 * `nValue`: any number.
 *
 * $RETURNS$
 * The hyperbolic tangent, from -1 to 1.
 *
 * $DESCRIPTION$
 * TanH() calculates `SinH( nValue ) / CosH( nValue )`. It turns a number of
 * any size into one from -1 to 1 and keeps its sign. Large numbers come
 * close to 1.
 *
 * $NOTES$
 * `nValue` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TanH( 0 )                OK
 * Round( TanH( 1 ), 6 )    OK
 * TanH( -1 ) == -TanH( 1 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CosH(), SinH()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'TanH( 0 )                ', TanH( 0 ), 0 )
   Check( 'Round( TanH( 1 ), 6 )    ', Round( TanH( 1 ), 6 ), 0.761594 )
   Check( 'TanH( -1 ) == -TanH( 1 ) ', TanH( -1 ) == -TanH( 1 ), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
