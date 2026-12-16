/*
 * $DOC$
 * $NAME$
 * Bin2I()
 *
 * $ONELINER$
 * Decode two bytes as a signed 16-bit number
 *
 * $SYNTAX$
 * Bin2I( cSignedInt ) --> nNumber
 *
 * $ARGUMENTS$
 * `cSignedInt`: a byte string. Only the first two bytes are read.
 *
 * $RETURNS$
 * An integer from -32768 to 32767, without decimals.
 *
 * $DESCRIPTION$
 * Reads the first two bytes of `cSignedInt` as a 16-bit signed integer in
 * little-endian order: the first byte is the low byte, the second byte is
 * the high byte. A high byte from 128 up gives a negative number (two's
 * complement), so BChr( 255 ) + BChr( 255 ) is -1.
 *
 * I2Bin() makes such a string from a number. Bin2W() reads the same two
 * bytes as an unsigned number from 0 to 65535.
 *
 * $NOTES$
 * A string shorter than two bytes is read as if the missing bytes were 0.
 * An empty string gives 0 and a single byte gives its own value (0 to 255).
 * Bytes after the second are ignored.
 *
 * The string is read byte by byte, not character by character. A UTF-8
 * character from code 128 up takes two to four bytes, so "é" (the bytes 195
 * and 169) gives -22077. Build binary data with BChr(), not with Chr() above
 * 127.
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
 * I2Bin(), Bin2W(), W2Bin(), Bin2L(), Bin2U(), L2Bin(), BChr(), BAsc(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Low byte first', Bin2I( BChr( 52 ) + BChr( 18 ) ), 4660 )
   s_Check( 'Text bytes', Bin2I( "AB" ), 16961 )
   s_Check( 'Zero', Bin2I( BChr( 0 ) + BChr( 0 ) ), 0 )
   s_Check( 'Minus one', Bin2I( BChr( 255 ) + BChr( 255 ) ), -1 )
   s_Check( 'Maximum', Bin2I( BChr( 255 ) + BChr( 127 ) ), 32767 )
   s_Check( 'Minimum', Bin2I( BChr( 0 ) + BChr( 128 ) ), -32768 )

   // A short string is padded with zero bytes
   s_Check( 'Empty string', Bin2I( "" ), 0 )
   s_Check( 'One byte', Bin2I( BChr( 200 ) ), 200 )

   // Bytes after the second are ignored
   s_Check( 'Extra bytes ignored', Bin2I( BChr( 1 ) + BChr( 0 ) + BChr( 255 ) + BChr( 255 ) ), 1 )

   // "é" is two bytes in UTF-8: 195 and 169
   s_Check( 'UTF-8 bytes', Bin2I( "é" ), -22077 )

   s_Check( 'Round trip positive', Bin2I( I2Bin( 12345 ) ), 12345 )
   s_Check( 'Round trip negative', Bin2I( I2Bin( -12345 ) ), -12345 )
   s_Check( 'Bytes from W2Bin( 65535 )', Bin2I( W2Bin( 65535 ) ), -1 )

   s_Check( 'Expected error: number', s_ErrorCode( {|| Bin2I( 1 ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| Bin2I( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| Bin2I() } ), 1102 )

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
