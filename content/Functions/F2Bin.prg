/*
 * $DOC$
 * $NAME$
 * F2Bin()
 *
 * $ONELINER$
 * Encode a number as a single precision floating-point number in four bytes
 *
 * $SYNTAX$
 * F2Bin( nNumber ) --> cFloat
 *
 * $ARGUMENTS$
 * `nNumber`: a numeric value, with or without decimals.
 *
 * $RETURNS$
 * A string of exactly four bytes: the number as a standard single precision
 * value (32 bits), with the lowest byte first (little-endian). The bytes may
 * include BChr( 0 ) and bytes from 128 up.
 *
 * $DESCRIPTION$
 * Encodes a number for binary data and file formats that store 32-bit
 * floating-point values. F2Bin( 1 ) gives the bytes BChr( 0 ), BChr( 0 ),
 * BChr( 128 ) and BChr( 63 ). Bin2F() reads such a string back.
 *
 * The number is rounded to the nearest single precision value. Single
 * precision holds about seven significant digits, so Bin2F( F2Bin( n ) ) is
 * not always n. 0.1 is stored as 0.100000001490116..., and the whole numbers
 * above 16777216 are not all kept exactly: F2Bin( 16777217 ) gives the same
 * bytes as F2Bin( 16777216 ).
 *
 * The result is binary data, not text. Measure it with BLen() and read
 * single bytes with BAsc().
 *
 * $NOTES$
 * The function always writes four bytes. It does not write eight-byte double
 * precision numbers.
 *
 * The value is not checked against the single precision range and no error
 * is raised. The largest single precision value is
 * 340282346638528859811704183484516925440. A number well above it gives the
 * bytes of infinity, a number well below its negative the bytes of minus
 * infinity. A number too close
 * to 0 gives 0 or a less precise very small value. Infinity and NaN (not a
 * number) are written as such.
 *
 * A missing argument, NIL or any value that is not a number raises argument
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
 * Bin2F(), FToC(), L2Bin(), U2Bin(), I2Bin(), W2Bin(), BChr(), BAsc(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cMaximum := BChr( 255 ) + BChr( 255 ) + BChr( 127 ) + BChr( 127 )
   LOCAL cInfinity := BChr( 0 ) + BChr( 0 ) + BChr( 128 ) + BChr( 127 )
   LOCAL cMinusInfinity := BChr( 0 ) + BChr( 0 ) + BChr( 128 ) + BChr( 255 )

   s_Check( 'Four bytes', BLen( F2Bin( 1 ) ), 4 )
   s_Check( 'One', F2Bin( 1 ), BChr( 0 ) + BChr( 0 ) + BChr( 128 ) + BChr( 63 ) )
   s_Check( 'One and a half', F2Bin( 1.5 ), BChr( 0 ) + BChr( 0 ) + BChr( 192 ) + BChr( 63 ) )
   s_Check( 'Minus two', F2Bin( -2 ), BChr( 0 ) + BChr( 0 ) + BChr( 0 ) + BChr( 192 ) )
   s_Check( 'Zero', F2Bin( 0 ), Replicate( BChr( 0 ), 4 ) )

   // 0.1 is rounded to the nearest single precision value
   s_Check( 'Rounded value of 0.1', F2Bin( 0.1 ), BChr( 205 ) + BChr( 204 ) + BChr( 204 ) + BChr( 61 ) )
   s_Check( 'Precision lost above 16777216', F2Bin( 16777217 ), F2Bin( 16777216 ) )

   // Out of range values give infinity, without an error
   s_Check( 'Largest finite value', F2Bin( Bin2F( cMaximum ) ), cMaximum )
   s_Check( 'Too large gives infinity', F2Bin( Bin2F( cMaximum ) * 2 ), cInfinity )
   s_Check( 'Too small gives minus infinity', F2Bin( -Bin2F( cMaximum ) * 2 ), cMinusInfinity )

   s_Check( 'Round trip', Bin2F( F2Bin( -1234.5 ) ), -1234.5 )
   s_Check( 'Round trip of a whole number', Bin2F( F2Bin( 16777216 ) ), 16777216 )

   s_Check( 'Expected error: string', s_ErrorCode( {|| F2Bin( "1" ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| F2Bin( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| F2Bin() } ), 1102 )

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
