/*
 * $DOC$
 * $NAME$
 * I2Bin()
 *
 * $ONELINER$
 * Encode a number as a signed 16-bit integer in two bytes
 *
 * $SYNTAX$
 * I2Bin( nInteger ) --> cBinaryInteger
 *
 * $ARGUMENTS$
 * `nInteger`: a numeric value. The range -32768 to 32767 is kept exactly.
 * A fractional part is discarded towards zero.
 *
 * $RETURNS$
 * A string of exactly two bytes, with the low byte first (little-endian).
 * The bytes may include BChr( 0 ) and bytes from 128 up.
 *
 * $DESCRIPTION$
 * Encodes a 16-bit integer for binary data and file formats. Negative
 * numbers are written in two's complement, so I2Bin( -1 ) is two bytes
 * BChr( 255 ). Bin2I() decodes the result as a signed number and Bin2W() as
 * an unsigned number.
 *
 * The result is binary data, not text. It is usually not valid UTF-8, so
 * measure it with BLen() and read single bytes with BAsc() or BSubStr().
 * Use Str() when a printable number is needed.
 *
 * $NOTES$
 * The value is not checked against the 16-bit range. Only the low 16 bits
 * of the integer part are written, so the number wraps around: I2Bin( 65535 )
 * gives the same bytes as I2Bin( -1 ), I2Bin( 65536 ) gives two zero bytes
 * and I2Bin( 70000 ) gives the same bytes as I2Bin( 4464 ). No error is
 * raised. W2Bin() raises an error for a value outside 0..65535 instead.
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
 * Bin2I(), Bin2W(), W2Bin(), L2Bin(), Bin2L(), Bin2U(), BChr(), BAsc(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Two bytes', BLen( I2Bin( 4660 ) ), 2 )
   s_Check( 'Low byte first', I2Bin( 4660 ), BChr( 52 ) + BChr( 18 ) )
   s_Check( 'Zero', I2Bin( 0 ), BChr( 0 ) + BChr( 0 ) )
   s_Check( 'Minus one', I2Bin( -1 ), BChr( 255 ) + BChr( 255 ) )
   s_Check( 'Maximum', I2Bin( 32767 ), BChr( 255 ) + BChr( 127 ) )
   s_Check( 'Minimum', I2Bin( -32768 ), BChr( 0 ) + BChr( 128 ) )

   // Only the low 16 bits are kept, larger values wrap around
   s_Check( '65535 wraps to -1', Bin2I( I2Bin( 65535 ) ), -1 )
   s_Check( '65536 wraps to 0', I2Bin( 65536 ), BChr( 0 ) + BChr( 0 ) )
   s_Check( '70000 wraps to 4464', I2Bin( 70000 ), BChr( 112 ) + BChr( 17 ) )
   s_Check( '32768 reads as -32768', Bin2I( I2Bin( 32768 ) ), -32768 )

   // The fractional part is discarded towards zero
   s_Check( 'Positive fraction', Bin2I( I2Bin( 12.75 ) ), 12 )
   s_Check( 'Negative fraction', Bin2I( I2Bin( -12.75 ) ), -12 )

   s_Check( 'Round trip signed', Bin2I( I2Bin( -12345 ) ), -12345 )
   s_Check( 'Round trip unsigned', Bin2W( I2Bin( -1 ) ), 65535 )

   s_Check( 'Expected error: string', s_ErrorCode( {|| I2Bin( "1" ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| I2Bin( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| I2Bin() } ), 1102 )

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
