/*
 * $DOC$
 * $NAME$
 * CToN()
 *
 * $ONELINER$
 * Convert a string of digits to an integer of the specified base
 *
 * $SYNTAX$
 * CToN( cDigits, [nBase], [lNegative] ) --> nInteger
 *
 * $ARGUMENTS$
 * `cDigits`: the digits. After 9 come the letters from A, upper or lower
 * case. Spaces around them are passed over.
 *
 * `nBase`: the base of the number, from 2 to 36. The default is 10.
 *
 * `lNegative`: `.T.` reads the 64 bits as a number with a sign. The default
 * is `.F.`.
 *
 * $RETURNS$
 * The number. 0 when the string is not a number in this base or when it does
 * not fit in 64 bits.
 *
 * $DESCRIPTION$
 * CToN() reads a whole number written in any base: 2 for binary, 16 for
 * hexadecimal, 10 for an ordinary one. NToC() is the reverse.
 *
 * $NOTES$
 * A minus sign or a decimal point is not a digit, so the result is 0. Use
 * Val() for such numbers.
 *
 * `cDigits` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CToN( "60000" )                     OK
 * CToN( "11", 2 )                     OK
 * CToN( "1110101001100000", 2 )       OK
 * CToN( "ABCD", 16 )                  OK
 * CToN( "XXP", 36 )                   OK
 * CToN( "  ff  ", 16 )                OK
 * CToN( "FFFFFFFFFFFFFFFF", 16, .T. ) OK
 * CToN( "12G", 16 )                   OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * HexToNum(), NToC(), Val()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CToN( "60000" )                     ', CToN( "60000" ), 60000 )
   Check( 'CToN( "11", 2 )                     ', CToN( "11", 2 ), 3 )
   Check( 'CToN( "1110101001100000", 2 )       ', CToN( "1110101001100000", 2 ), 60000 )
   Check( 'CToN( "ABCD", 16 )                  ', CToN( "ABCD", 16 ), 43981 )
   Check( 'CToN( "XXP", 36 )                   ', CToN( "XXP", 36 ), 43981 )
   Check( 'CToN( "  ff  ", 16 )                ', CToN( "  ff  ", 16 ), 255 )
   Check( 'CToN( "FFFFFFFFFFFFFFFF", 16, .T. ) ', CToN( "FFFFFFFFFFFFFFFF", 16, .T. ), -1 )
   Check( 'CToN( "12G", 16 )                   ', CToN( "12G", 16 ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
