/*
 * $DOC$
 * $NAME$
 * FToC()
 *
 * $ONELINER$
 * Encode a number as an 8-byte floating point string
 *
 * $SYNTAX$
 * FToC( nNumber ) --> cFloat
 *
 * $ARGUMENTS$
 * `nNumber`: the number to encode. An integer is converted to a floating
 * point number first.
 *
 * $RETURNS$
 * A byte string of exactly eight bytes.
 *
 * $DESCRIPTION$
 * FToC() stores `nNumber` as a 64-bit IEEE 754 double precision number and
 * returns its eight bytes in little-endian order: the first byte holds the
 * lowest bits of the fraction, the eighth byte holds the sign and the
 * highest bits of the exponent. 1 gives the bytes 0, 0, 0, 0, 0, 0, 240 and
 * 63, -2 gives seven bytes 0 and the byte 192.
 *
 * CToF() reads such a string back and gives the same floating point number,
 * bit for bit. An integer larger than 9007199254740992 (2 ^ 53) in absolute
 * value may lose its lowest digits when it is converted to floating point.
 *
 * The result is binary data, not text. Count it with BLen(), not with
 * Len(), and compare it with strings built with BChr(), never with Chr()
 * above 127.
 *
 * $NOTES$
 * Bin2F() and F2Bin() do the same with four bytes and single precision,
 * which keeps about seven significant digits. Their bytes are not the first
 * four bytes of FToC(), the two formats are different.
 *
 * A missing argument, NIL or any value that is not a number raises
 * argument error 1102. The example calls the function with such values on
 * purpose. s_ErrorCode() catches the error so that the example continues. A
 * missing or different error is reported as ERROR.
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
 * CToF(), F2Bin(), L2Bin(), Bin2L(), BChr(), BLen(), StrToHex()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cZeros := Replicate( BChr( 0 ), 6 )

   s_Check( 'Eight bytes', BLen( FToC( 123.456 ) ), 8 )
   s_Check( 'Zero', FToC( 0 ), Replicate( BChr( 0 ), 8 ) )
   s_Check( 'One', FToC( 1 ), cZeros + BChr( 240 ) + BChr( 63 ) )
   s_Check( 'One and a half', FToC( 1.5 ), cZeros + BChr( 248 ) + BChr( 63 ) )
   s_Check( 'One half', FToC( 0.5 ), cZeros + BChr( 224 ) + BChr( 63 ) )
   s_Check( 'Minus two', FToC( -2 ), Replicate( BChr( 0 ), 7 ) + BChr( 192 ) )

   // 0.1 has no exact binary value, its lowest byte comes first
   s_Check( 'One tenth', FToC( 0.1 ), BChr( 154 ) + Replicate( BChr( 153 ), 5 ) + BChr( 185 ) + BChr( 63 ) )

   // An integer and the same value with decimals give the same bytes
   s_Check( 'Integer argument', FToC( 1 ), FToC( 1.0 ) )

   s_Check( 'Round trip', CToF( FToC( 3.14159 ) ), 3.14159 )
   s_Check( 'Round trip negative', CToF( FToC( -123456.789 ) ), -123456.789 )
   s_Check( 'Round trip one tenth', CToF( FToC( 0.1 ) ), 0.1 )

   s_Check( 'Expected error: string', s_ErrorCode( {|| FToC( "1" ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| FToC( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| FToC() } ), 1102 )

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
