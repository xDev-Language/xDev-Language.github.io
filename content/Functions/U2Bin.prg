/*
 * $DOC$
 * $NAME$
 * U2Bin()
 *
 * $ONELINER$
 * Encode a number as an unsigned 32-bit integer in four bytes
 *
 * $SYNTAX$
 * U2Bin( nNumber ) --> cInteger
 *
 * $ARGUMENTS$
 * `nNumber`: a numeric value. The range 0 to 4294967295 is kept exactly. A
 * fractional part is discarded towards zero.
 *
 * $RETURNS$
 * A string of exactly four bytes, with the lowest byte first
 * (little-endian). The bytes may include BChr( 0 ) and bytes from 128 up.
 *
 * $DESCRIPTION$
 * Encodes an unsigned 32-bit integer for binary data and file formats.
 * U2Bin( 305419896 ) gives the bytes BChr( 120 ), BChr( 86 ), BChr( 52 ) and
 * BChr( 18 ). Bin2U() reads such a string back as a number from 0 to
 * 4294967295.
 *
 * U2Bin() writes the low 32 bits of the integer part, the same bytes as
 * L2Bin(). The two names only tell the reader which range is meant.
 *
 * The result is binary data, not text. Measure it with BLen() and read
 * single bytes with BAsc().
 *
 * $NOTES$
 * The value is not checked against the 32-bit range and no error is raised.
 * Only the low 32 bits are written, so the number wraps around:
 * U2Bin( 4294967296 ) gives four zero bytes and U2Bin( 4294967297 ) gives the
 * same bytes as U2Bin( 1 ).
 *
 * A negative number is written in two's complement, so U2Bin( -1 ) gives
 * four bytes BChr( 255 ) and Bin2U() reads them as 4294967295.
 *
 * The fractional part is discarded before the bits are taken, so
 * U2Bin( 1234.9 ) is U2Bin( 1234 ) and U2Bin( -0.9 ) is U2Bin( 0 ).
 *
 * The number is first converted to a signed 64-bit integer. A floating-point
 * value outside that range gives an undefined result. An unsigned 64-bit
 * value above 9223372036854775807 raises error 3105.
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
 * Bin2U(), L2Bin(), Bin2L(), I2Bin(), W2Bin(), F2Bin(), BChr(), BAsc(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nBig AS UINT64 := 18446744073709551615

   s_Check( 'Four bytes', BLen( U2Bin( 305419896 ) ), 4 )
   s_Check( 'Lowest byte first', U2Bin( 305419896 ), BChr( 120 ) + BChr( 86 ) + BChr( 52 ) + BChr( 18 ) )
   s_Check( 'Zero', U2Bin( 0 ), Replicate( BChr( 0 ), 4 ) )
   s_Check( 'Maximum', U2Bin( 4294967295 ), Replicate( BChr( 255 ), 4 ) )
   s_Check( 'High bit', U2Bin( 2147483648 ), BChr( 0 ) + BChr( 0 ) + BChr( 0 ) + BChr( 128 ) )

   // Only the low 32 bits are kept, larger values wrap around
   s_Check( '4294967296 wraps to 0', U2Bin( 4294967296 ), Replicate( BChr( 0 ), 4 ) )
   s_Check( '4294967297 wraps to 1', U2Bin( 4294967297 ), U2Bin( 1 ) )

   // A negative number is written in two's complement
   s_Check( 'Minus one', U2Bin( -1 ), Replicate( BChr( 255 ), 4 ) )
   s_Check( 'Minus one read back', Bin2U( U2Bin( -1 ) ), 4294967295 )
   s_Check( 'Same bytes as L2Bin()', U2Bin( -123456789 ), L2Bin( -123456789 ) )

   // The fractional part is discarded towards zero
   s_Check( 'Positive fraction', U2Bin( 1234.9 ), U2Bin( 1234 ) )
   s_Check( 'Negative fraction', U2Bin( -0.9 ), U2Bin( 0 ) )

   s_Check( 'Round trip', Bin2U( U2Bin( 3000000000 ) ), 3000000000 )

   s_Check( 'Expected error: unsigned 64-bit value', s_ErrorCode( {|| U2Bin( nBig ) } ), 3105 )
   s_Check( 'Expected error: string', s_ErrorCode( {|| U2Bin( "1" ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| U2Bin( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| U2Bin() } ), 1102 )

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
