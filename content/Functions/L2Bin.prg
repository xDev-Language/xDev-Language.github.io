/*
 * $DOC$
 * $NAME$
 * L2Bin()
 *
 * $ONELINER$
 * Encode a number as a 32-bit integer in four bytes
 *
 * $SYNTAX$
 * L2Bin( nExp ) --> cBinaryInteger
 *
 * $ARGUMENTS$
 * `nExp`: a numeric value. The range -2147483648 to 4294967295 is kept
 * exactly. A fractional part is discarded towards zero.
 *
 * $RETURNS$
 * A string of exactly four bytes, with the lowest byte first
 * (little-endian). The bytes may include BChr( 0 ) and bytes from 128 up.
 *
 * $DESCRIPTION$
 * Encodes a 32-bit integer for binary data and file formats. Negative
 * numbers are written in two's complement, so L2Bin( -1 ) is four bytes
 * BChr( 255 ). Bin2L() decodes the result as a signed number and Bin2U() as
 * an unsigned number. Numbers from 2147483648 to 4294967295 are written as
 * unsigned values, so Bin2U() reads them back exactly and Bin2L() reads
 * them as negative numbers.
 *
 * The result is binary data, not text. It is usually not valid UTF-8, so
 * measure it with BLen() and read single bytes with BAsc() or BSubStr().
 * Use Str() when a printable number is needed.
 *
 * $NOTES$
 * The value is not checked against the 32-bit range. Only the low 32 bits
 * of the integer part are written, so the number wraps around:
 * L2Bin( 4294967296 ) gives four zero bytes and L2Bin( 4294967297 ) gives
 * the same bytes as L2Bin( 1 ). No error is raised. The number is first
 * converted to a 64-bit integer, so a value outside that range gives an
 * undefined result.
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
 * Bin2L(), Bin2U(), U2Bin(), I2Bin(), Bin2I(), W2Bin(), Bin2W(), BChr(), BAsc(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Four bytes', BLen( L2Bin( 305419896 ) ), 4 )
   s_Check( 'Lowest byte first', L2Bin( 305419896 ), BChr( 120 ) + BChr( 86 ) + BChr( 52 ) + BChr( 18 ) )
   s_Check( 'Zero', L2Bin( 0 ), Replicate( BChr( 0 ), 4 ) )
   s_Check( 'Minus one', L2Bin( -1 ), Replicate( BChr( 255 ), 4 ) )
   s_Check( 'Signed maximum', L2Bin( 2147483647 ), BChr( 255 ) + BChr( 255 ) + BChr( 255 ) + BChr( 127 ) )
   s_Check( 'Signed minimum', L2Bin( -2147483648 ), BChr( 0 ) + BChr( 0 ) + BChr( 0 ) + BChr( 128 ) )
   s_Check( 'Unsigned maximum', L2Bin( 4294967295 ), Replicate( BChr( 255 ), 4 ) )

   // 2147483648 and -2147483648 give the same four bytes
   s_Check( 'High bit as unsigned', Bin2U( L2Bin( 2147483648 ) ), 2147483648 )
   s_Check( 'High bit as signed', Bin2L( L2Bin( 2147483648 ) ), -2147483648 )

   // Only the low 32 bits are kept, larger values wrap around
   s_Check( '4294967296 wraps to 0', L2Bin( 4294967296 ), Replicate( BChr( 0 ), 4 ) )
   s_Check( '4294967297 wraps to 1', L2Bin( 4294967297 ), BChr( 1 ) + Replicate( BChr( 0 ), 3 ) )

   // The fractional part is discarded towards zero
   s_Check( 'Positive fraction', Bin2L( L2Bin( 1234.9 ) ), 1234 )
   s_Check( 'Negative fraction', Bin2L( L2Bin( -1234.9 ) ), -1234 )

   s_Check( 'Round trip signed', Bin2L( L2Bin( -123456789 ) ), -123456789 )
   s_Check( 'Round trip unsigned', Bin2U( L2Bin( 3000000000 ) ), 3000000000 )

   s_Check( 'Expected error: string', s_ErrorCode( {|| L2Bin( "1" ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| L2Bin( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| L2Bin() } ), 1102 )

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
