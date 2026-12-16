/*
 * $DOC$
 * $NAME$
 * Bin2U()
 *
 * $ONELINER$
 * Decode four bytes as an unsigned 32-bit number
 *
 * $SYNTAX$
 * Bin2U( cInteger ) --> nNumber
 *
 * $ARGUMENTS$
 * `cInteger`: a byte string. Only the first four bytes are read.
 *
 * $RETURNS$
 * An integer from 0 to 4294967295, without decimals.
 *
 * $DESCRIPTION$
 * Reads the first four bytes of `cInteger` as a 32-bit unsigned integer in
 * little-endian order: the first byte is the lowest, the fourth byte is the
 * highest. The result is never negative.
 *
 * Bin2L() reads the same four bytes as a signed number, so four bytes
 * BChr( 255 ) give 4294967295 here and -1 in Bin2L(). L2Bin() makes four
 * bytes from a number and its result can be read with either function.
 *
 * $NOTES$
 * A string shorter than four bytes is read as if the missing bytes were 0.
 * An empty string gives 0. Bytes after the fourth are ignored.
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
 * Bin2L(), L2Bin(), U2Bin(), Bin2W(), W2Bin(), Bin2I(), I2Bin(), BChr(), BAsc(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Lowest byte first', Bin2U( BChr( 120 ) + BChr( 86 ) + BChr( 52 ) + BChr( 18 ) ), 305419896 )
   s_Check( 'Zero', Bin2U( Replicate( BChr( 0 ), 4 ) ), 0 )
   s_Check( 'High bit', Bin2U( BChr( 0 ) + BChr( 0 ) + BChr( 0 ) + BChr( 128 ) ), 2147483648 )
   s_Check( 'Maximum', Bin2U( Replicate( BChr( 255 ), 4 ) ), 4294967295 )

   // A short string is padded with zero bytes
   s_Check( 'Empty string', Bin2U( "" ), 0 )
   s_Check( 'Two bytes', Bin2U( BChr( 1 ) + BChr( 2 ) ), 513 )

   // Bytes after the fourth are ignored
   s_Check( 'Extra bytes ignored', Bin2U( BChr( 1 ) + Replicate( BChr( 0 ), 3 ) + BChr( 255 ) ), 1 )

   // "€" is three bytes in UTF-8: 226, 130 and 172
   s_Check( 'UTF-8 bytes', Bin2U( "€" ), 11305698 )

   s_Check( 'Bytes from L2Bin( -1 )', Bin2U( L2Bin( -1 ) ), 4294967295 )
   s_Check( 'Round trip', Bin2U( L2Bin( 3000000000 ) ), 3000000000 )
   s_Check( 'Signed reading of the same bytes', Bin2L( L2Bin( 3000000000 ) ), -1294967296 )

   s_Check( 'Expected error: number', s_ErrorCode( {|| Bin2U( 1 ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| Bin2U( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| Bin2U() } ), 1102 )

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
