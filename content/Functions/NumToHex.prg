/*
 * $DOC$
 * $NAME$
 * NumToHex()
 *
 * $ONELINER$
 * Write a number or a pointer as hexadecimal digits
 *
 * $SYNTAX$
 * NumToHex( nNumber | pPointer, [nLength] ) --> cHexString
 *
 * $ARGUMENTS$
 * `nNumber`: the number to convert. A fractional part is discarded towards
 * zero.
 *
 * `pPointer`: a pointer value. Its address is converted.
 *
 * `nLength`: the minimum length of the result. A shorter result is padded
 * with leading zeroes. When it is missing, NIL, 0 or negative, no padding
 * is added. A fractional part is discarded.
 *
 * $RETURNS$
 * A string of upper case hexadecimal digits 0..9 and A..F, without a sign,
 * a prefix or spaces. The value 0 gives "0".
 *
 * $DESCRIPTION$
 * NumToHex() writes the integer part of `nNumber` as a 64-bit
 * two's-complement bit pattern. A positive number gives only as many digits
 * as it needs, so 255 gives "FF". A negative number always gives 16 digits:
 * -1 gives "FFFFFFFFFFFFFFFF" and -128 gives "FFFFFFFFFFFFFF80".
 *
 * The fractional part is discarded towards zero, not rounded: 255.9 gives
 * "FF" and -1.9 gives the same text as -1.
 *
 * `nLength` only adds zeroes at the left. A value that needs more digits
 * than `nLength` is never cut: NumToHex( 4660, 2 ) is "1234". The padding
 * is also zeroes for a negative number, so NumToHex( -1, 20 ) is four
 * zeroes followed by sixteen F digits.
 *
 * HexToNum() performs the reverse conversion and reads 16 digits as a
 * signed 64-bit value, so HexToNum( NumToHex( n ) ) gives n again for every
 * integer in the 64-bit range.
 *
 * $NOTES$
 * A number outside the signed 64-bit range has no defined result. Use
 * NumToHex() only for integers from -9223372036854775808 to
 * 9223372036854775807.
 *
 * A missing first argument, NIL or a value that is neither a number nor a
 * pointer raises argument error 1102. An `nLength` that is neither NIL nor
 * a number also raises error 1102.
 * The example catches deliberate argument errors and verifies their error
 * codes. A missing or different error fails the check.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * HexToNum(), StrToHex(), HexToStr(), NToC(), Str(), CStr()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Zero', NumToHex( 0 ), "0" )
   s_Check( 'One digit', NumToHex( 10 ), "A" )
   s_Check( 'Byte', NumToHex( 255 ), "FF" )
   s_Check( 'Word', NumToHex( 4660 ), "1234" )
   s_Check( '32 bits', NumToHex( 4294967295 ), "FFFFFFFF" )
   s_Check( 'Maximum signed', NumToHex( 9223372036854775807 ), "7FFFFFFFFFFFFFFF" )
   s_Check( 'Minus one', NumToHex( -1 ), "FFFFFFFFFFFFFFFF" )
   s_Check( 'Negative byte', NumToHex( -128 ), "FFFFFFFFFFFFFF80" )
   s_Check( 'Padding', NumToHex( 255, 4 ), "00FF" )
   s_Check( 'Padding of zero', NumToHex( 0, 8 ), "00000000" )
   s_Check( 'Not cut', NumToHex( 4660, 2 ), "1234" )
   s_Check( 'Length zero', NumToHex( 255, 0 ), "FF" )
   s_Check( 'Negative length', NumToHex( 255, -3 ), "FF" )
   s_Check( 'NIL length', NumToHex( 255, NIL ), "FF" )
   s_Check( 'Fractional length', NumToHex( 1, 4.7 ), "0001" )
   s_Check( 'Padding of negative', NumToHex( -1, 20 ), "0000" + Replicate( "F", 16 ) )
   s_Check( 'Decimals discarded', NumToHex( 255.9 ), "FF" )
   s_Check( 'Negative decimals', NumToHex( -1.9 ), NumToHex( -1 ) )
   s_Check( 'Round trip positive', HexToNum( NumToHex( 123456789 ) ), 123456789 )
   s_Check( 'Round trip negative', HexToNum( NumToHex( -5 ) ), -5 )

   s_Check( 'Expected argument error: string', s_ErrorCode( {|| NumToHex( "FF" ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| NumToHex( NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| NumToHex() } ), 1102 )
   s_Check( 'Expected argument error: length', s_ErrorCode( {|| NumToHex( 1, "4" ) } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
