/*
 * $DOC$
 * $NAME$
 * Mantissa()
 *
 * $ONELINER$
 * Calculate the mantissa of a floating point number
 *
 * $SYNTAX$
 * Mantissa( nFloat ) --> nMantissa
 *
 * $ARGUMENTS$
 * `nFloat`: any number.
 *
 * $RETURNS$
 * The mantissa, from 1 to less than 2, with the sign of `nFloat`. 0 for 0.
 *
 * $DESCRIPTION$
 * The computer keeps a floating point number as a mantissa and a power of
 * two. `Mantissa( nFloat ) * 2 ^ Exponent( nFloat )` gives the number back.
 *
 * 100 is 1.5625 * 2 ^ 6, so its mantissa is 1.5625 and its exponent 6.
 *
 * $NOTES$
 * `nFloat` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Mantissa( 0 )                               OK
 * Mantissa( 100 )                             OK
 * Mantissa( -100 )                            OK
 * Round( Mantissa( 0.01 ), 6 )                OK
 * Mantissa( -1.01 )                           OK
 * Mantissa( nValue ) * 2 ^ Exponent( nValue ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Exponent()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nValue := 123.456

   Check( 'Mantissa( 0 )                               ', Mantissa( 0 ), 0 )
   Check( 'Mantissa( 100 )                             ', Mantissa( 100 ), 1.5625 )
   Check( 'Mantissa( -100 )                            ', Mantissa( -100 ), -1.5625 )
   Check( 'Round( Mantissa( 0.01 ), 6 )                ', Round( Mantissa( 0.01 ), 6 ), 1.28 )
   Check( 'Mantissa( -1.01 )                           ', Mantissa( -1.01 ), -1.01 )
   Check( 'Mantissa( nValue ) * 2 ^ Exponent( nValue ) ', Mantissa( nValue ) * 2 ^ Exponent( nValue ), nValue )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
