/*
 * $DOC$
 * $NAME$
 * Exponent()
 *
 * $ONELINER$
 * Calculate the exponent of a floating point number
 *
 * $SYNTAX$
 * Exponent( nFloat ) --> nExponent
 *
 * $ARGUMENTS$
 * `nFloat`: any number.
 *
 * $RETURNS$
 * The exponent, a whole number. 0 for 0.
 *
 * $DESCRIPTION$
 * The computer keeps a floating point number as a mantissa and a power of
 * two. Exponent() gives that power.
 * `Mantissa( nFloat ) * 2 ^ Exponent( nFloat )` gives the number back.
 *
 * 100 is between 2 ^ 6 = 64 and 2 ^ 7 = 128, so its exponent is 6. A number
 * between -1 and 1 has a negative exponent.
 *
 * $NOTES$
 * `nFloat` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Exponent( 0 )     OK
 * Exponent( 100 )   OK
 * Exponent( -100 )  OK
 * Exponent( -1.01 ) OK
 * Exponent( -2.01 ) OK
 * Exponent( 0.01 )  OK
 * Exponent( -0.01 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Mantissa()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Exponent( 0 )     ', Exponent( 0 ), 0 )
   Check( 'Exponent( 100 )   ', Exponent( 100 ), 6 )
   Check( 'Exponent( -100 )  ', Exponent( -100 ), 6 )
   Check( 'Exponent( -1.01 ) ', Exponent( -1.01 ), 0 )
   Check( 'Exponent( -2.01 ) ', Exponent( -2.01 ), 1 )
   Check( 'Exponent( 0.01 )  ', Exponent( 0.01 ), -7 )
   Check( 'Exponent( -0.01 ) ', Exponent( -0.01 ), -7 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
