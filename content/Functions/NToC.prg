/*
 * $DOC$
 * $NAME$
 * NToC()
 *
 * $ONELINER$
 * Convert an integer to a string of digits for a specified number base
 *
 * $SYNTAX$
 * NToC( nInteger, [nBase], [nLength], [cPad] ) --> cString
 *
 * $ARGUMENTS$
 * `nInteger`: the number. Its fraction is cut off.
 *
 * `nBase`: the base of the result, from 2 to 36. The default is 10.
 *
 * `nLength`: the length of the result. By default as many digits as needed.
 *
 * `cPad`: the character put before the digits to reach `nLength`, a space by
 * default.
 *
 * $RETURNS$
 * The digits as a string. After 9 come the letters from A to Z.
 *
 * $DESCRIPTION$
 * NToC() writes a whole number in any base: 2 for binary, 16 for
 * hexadecimal. `NToC( 48, 2, 8, "0" )` shows the 8 bits of a byte.
 *
 * CToN() is the reverse.
 *
 * $NOTES$
 * A number too long for `nLength`, or a wrong base, gives asterisks.
 *
 * A negative number is written as its 64 bits, so -1 in base 16 is sixteen
 * letters F.
 *
 * `nInteger` that is not a number, or a negative `nLength`, raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * NToC( 60000 )         OK
 * NToC( 60000, 10, 7 )  OK
 * NToC( 60000, 2 )      OK
 * NToC( 48, 2, 8, "0" ) OK
 * NToC( 43981, 16 )     OK
 * NToC( 43981, 36, 4 )  OK
 * NToC( -1, 16 )        OK
 * NToC( 60000, 10, 3 )  OK
 * NToC( 60000, 1, 4 )   OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CToN(), NumToHex(), Str()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'NToC( 60000 )         ', NToC( 60000 ), "60000" )
   Check( 'NToC( 60000, 10, 7 )  ', NToC( 60000, 10, 7 ), "  60000" )
   Check( 'NToC( 60000, 2 )      ', NToC( 60000, 2 ), "1110101001100000" )
   Check( 'NToC( 48, 2, 8, "0" ) ', NToC( 48, 2, 8, "0" ), "00110000" )
   Check( 'NToC( 43981, 16 )     ', NToC( 43981, 16 ), "ABCD" )
   Check( 'NToC( 43981, 36, 4 )  ', NToC( 43981, 36, 4 ), " XXP" )
   Check( 'NToC( -1, 16 )        ', NToC( -1, 16 ), "FFFFFFFFFFFFFFFF" )
   Check( 'NToC( 60000, 10, 3 )  ', NToC( 60000, 10, 3 ), "***" )
   Check( 'NToC( 60000, 1, 4 )   ', NToC( 60000, 1, 4 ), "****" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
