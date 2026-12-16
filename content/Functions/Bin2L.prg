/*
 * $DOC$
 * $NAME$
 * Bin2L()
 *
 * $ONELINER$
 * Decode four bytes as a signed 32-bit number
 *
 * $SYNTAX$
 * Bin2L( cSignedInt ) --> nNumber
 *
 * $ARGUMENTS$
 * `cSignedInt`: a byte string. Only the first four bytes are read.
 *
 * $RETURNS$
 * An integer from -2147483648 to 2147483647, without decimals.
 *
 * $DESCRIPTION$
 * Reads the first four bytes of `cSignedInt` as a 32-bit signed integer in
 * little-endian order: the first byte is the lowest, the fourth byte is the
 * highest. A fourth byte from 128 up gives a negative number (two's
 * complement), so four bytes BChr( 255 ) give -1.
 *
 * L2Bin() makes such a string from a number. Bin2U() reads the same four
 * bytes as an unsigned number from 0 to 4294967295.
 *
 * $NOTES$
 * A string shorter than four bytes is read as if the missing bytes were 0.
 * The missing high bytes are always 0, so a short string never gives a
 * negative number: Bin2L( I2Bin( -1 ) ) is 65535, not -1. An empty string
 * gives 0. Bytes after the fourth are ignored.
 *
 * The string is read byte by byte, not character by character. A UTF-8
 * character from code 128 up takes two to four bytes, so "€" (the bytes 226,
 * 130 and 172) gives 11305698. Build binary data with BChr(), not with Chr()
 * above 127.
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
 * L2Bin(), Bin2U(), Bin2I(), I2Bin(), Bin2W(), W2Bin(), BChr(), BAsc(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Lowest byte first', Bin2L( BChr( 120 ) + BChr( 86 ) + BChr( 52 ) + BChr( 18 ) ), 305419896 )
   s_Check( 'Zero', Bin2L( Replicate( BChr( 0 ), 4 ) ), 0 )
   s_Check( 'Minus one', Bin2L( Replicate( BChr( 255 ), 4 ) ), -1 )
   s_Check( 'Maximum', Bin2L( BChr( 255 ) + BChr( 255 ) + BChr( 255 ) + BChr( 127 ) ), 2147483647 )
   s_Check( 'Minimum', Bin2L( BChr( 0 ) + BChr( 0 ) + BChr( 0 ) + BChr( 128 ) ), -2147483648 )

   // A short string is padded with zero bytes, the sign is not extended
   s_Check( 'Empty string', Bin2L( "" ), 0 )
   s_Check( 'Two bytes', Bin2L( BChr( 1 ) + BChr( 2 ) ), 513 )
   s_Check( 'Three bytes', Bin2L( BChr( 0 ) + BChr( 0 ) + BChr( 128 ) ), 8388608 )
   s_Check( 'Bytes from I2Bin( -1 )', Bin2L( I2Bin( -1 ) ), 65535 )

   // Bytes after the fourth are ignored
   s_Check( 'Extra bytes ignored', Bin2L( BChr( 1 ) + Replicate( BChr( 0 ), 3 ) + BChr( 255 ) ), 1 )

   // "€" is three bytes in UTF-8: 226, 130 and 172
   s_Check( 'UTF-8 bytes', Bin2L( "€" ), 11305698 )

   s_Check( 'Round trip positive', Bin2L( L2Bin( 123456789 ) ), 123456789 )
   s_Check( 'Round trip negative', Bin2L( L2Bin( -123456789 ) ), -123456789 )

   s_Check( 'Expected error: number', s_ErrorCode( {|| Bin2L( 1 ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| Bin2L( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| Bin2L() } ), 1102 )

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
