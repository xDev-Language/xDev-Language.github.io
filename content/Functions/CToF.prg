/*
 * $DOC$
 * $NAME$
 * CToF()
 *
 * $ONELINER$
 * Decode eight bytes as a floating point number
 *
 * $SYNTAX$
 * CToF( cFloat ) --> nNumber
 *
 * $ARGUMENTS$
 * `cFloat`: a byte string. Only the first eight bytes are read.
 *
 * $RETURNS$
 * A number with decimals.
 *
 * $DESCRIPTION$
 * CToF() reads the first eight bytes of `cFloat` as a 64-bit IEEE 754
 * double precision number in little-endian order: the first byte holds the
 * lowest bits of the fraction, the eighth byte holds the sign and the
 * highest bits of the exponent. The bytes 0, 0, 0, 0, 0, 0, 240 and 63 give
 * 1, seven bytes 0 followed by the byte 192 give -2.
 *
 * FToC() makes such a string from a number. CToF( FToC( n ) ) gives back
 * the same floating point number, bit for bit.
 *
 * $NOTES$
 * A string shorter than eight bytes is read as if the missing bytes were 0.
 * The missing bytes are the highest ones, which hold the sign and the
 * exponent, so a short string gives 0 or a tiny positive number very close
 * to 0. An empty string gives 0. Bytes after the eighth are ignored.
 *
 * The string is read byte by byte, not character by character. A UTF-8
 * character from code 128 up takes two to four bytes. Build binary data
 * with BChr(), not with Chr() above 127.
 *
 * Bin2F() and F2Bin() work with four bytes and single precision. Eight
 * bytes made by FToC() are not read correctly by Bin2F(), and four bytes
 * made by F2Bin() are not read correctly by CToF().
 *
 * A missing argument, NIL or any value that is not a string raises argument
 * error 1102. The example calls the function with such values on purpose.
 * s_ErrorCode() catches the error so that the example continues. A missing
 * or different error is reported as ERROR.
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
 * FToC(), Bin2F(), Bin2L(), L2Bin(), BChr(), BLen(), HexToStr()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cZeros := Replicate( BChr( 0 ), 6 )

   s_Check( 'Zero', CToF( Replicate( BChr( 0 ), 8 ) ), 0 )
   s_Check( 'One', CToF( cZeros + BChr( 240 ) + BChr( 63 ) ), 1 )
   s_Check( 'One and a half', CToF( cZeros + BChr( 248 ) + BChr( 63 ) ), 1.5 )
   s_Check( 'Minus two', CToF( Replicate( BChr( 0 ), 7 ) + BChr( 192 ) ), -2 )
   s_Check( 'One tenth', CToF( BChr( 154 ) + Replicate( BChr( 153 ), 5 ) + BChr( 185 ) + BChr( 63 ) ), 0.1 )

   // A short string is padded with zero bytes at the high end
   s_Check( 'Empty string', CToF( "" ), 0 )
   s_Check( 'Seven bytes', CToF( cZeros + BChr( 240 ) ), CToF( cZeros + BChr( 240 ) + BChr( 0 ) ) )
   s_Check( 'One byte is above zero', CToF( BChr( 1 ) ) > 0, .T. )
   s_Check( 'One byte is tiny', CToF( BChr( 1 ) ) < 0.000001, .T. )

   // Bytes after the eighth are ignored
   s_Check( 'Extra bytes ignored', CToF( FToC( 1.5 ) + "xyz" ), 1.5 )

   s_Check( 'Round trip', CToF( FToC( 2.718281828 ) ), 2.718281828 )
   s_Check( 'Round trip negative', CToF( FToC( -0.001 ) ), -0.001 )
   s_Check( 'Round trip integer', CToF( FToC( 1000000 ) ), 1000000 )

   s_Check( 'Expected error: number', s_ErrorCode( {|| CToF( 1 ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| CToF( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| CToF() } ), 1102 )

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
