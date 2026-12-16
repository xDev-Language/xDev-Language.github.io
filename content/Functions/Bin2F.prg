/*
 * $DOC$
 * $NAME$
 * Bin2F()
 *
 * $ONELINER$
 * Decode four bytes as a single precision floating-point number
 *
 * $SYNTAX$
 * Bin2F( cFloat ) --> nNumber
 *
 * $ARGUMENTS$
 * `cFloat`: a byte string. Only the first four bytes are read.
 *
 * $RETURNS$
 * A floating-point number. It can also be infinity or NaN (not a number)
 * when the four bytes hold such a value.
 *
 * $DESCRIPTION$
 * Reads the first four bytes of `cFloat` as a standard single precision
 * number (32 bits) in little-endian order: the first byte is the lowest, the
 * fourth byte holds the sign and the high bits of the exponent. The four
 * bytes BChr( 0 ), BChr( 0 ), BChr( 128 ) and BChr( 63 ) give 1.
 *
 * The value is widened to a double precision number without any change, so
 * a number that single precision cannot hold exactly keeps its single
 * precision error. The bytes that F2Bin() makes from 0.1 are read back as
 * 0.100000001490116..., not as 0.1.
 *
 * F2Bin() makes such a string from a number.
 *
 * $NOTES$
 * The function always reads four bytes. It does not read eight-byte double
 * precision numbers.
 *
 * A string shorter than four bytes is read as if the missing bytes were 0.
 * The missing bytes are the high ones, so a cut string usually gives a very
 * small number or 0. An empty string gives 0. Bytes after the fourth are
 * ignored.
 *
 * Infinity, minus infinity and NaN come back as they are, no error is
 * raised. F2Bin() writes them back to the same bytes.
 *
 * The string is read byte by byte, not character by character. Build binary
 * data with BChr(), not with Chr() above 127.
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
 * F2Bin(), CToF(), Bin2L(), Bin2U(), L2Bin(), U2Bin(), BChr(), BAsc(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cMaximum := BChr( 255 ) + BChr( 255 ) + BChr( 127 ) + BChr( 127 )
   LOCAL cInfinity := BChr( 0 ) + BChr( 0 ) + BChr( 128 ) + BChr( 127 )
   LOCAL cMinusInfinity := BChr( 0 ) + BChr( 0 ) + BChr( 128 ) + BChr( 255 )
   LOCAL cNaN := BChr( 0 ) + BChr( 0 ) + BChr( 192 ) + BChr( 127 )

   s_Check( 'One', Bin2F( BChr( 0 ) + BChr( 0 ) + BChr( 128 ) + BChr( 63 ) ), 1 )
   s_Check( 'One and a half', Bin2F( BChr( 0 ) + BChr( 0 ) + BChr( 192 ) + BChr( 63 ) ), 1.5 )
   s_Check( 'A quarter', Bin2F( BChr( 0 ) + BChr( 0 ) + BChr( 128 ) + BChr( 62 ) ), 0.25 )
   s_Check( 'Minus two', Bin2F( BChr( 0 ) + BChr( 0 ) + BChr( 0 ) + BChr( 192 ) ), -2 )
   s_Check( 'Zero', Bin2F( Replicate( BChr( 0 ), 4 ) ), 0 )
   s_Check( 'Largest finite value', Bin2F( cMaximum ), 340282346638528859811704183484516925440 )

   // A short string is padded with zero bytes at the high end
   s_Check( 'Empty string', Bin2F( "" ), 0 )
   s_Check( 'Two bytes', Bin2F( BChr( 0 ) + BChr( 0 ) ), 0 )
   s_Check( 'Three bytes of one give a tiny number', Bin2F( BChr( 0 ) + BChr( 0 ) + BChr( 128 ) ) > 0, .T. )
   s_Check( 'Three bytes of one are below 0.000001', Bin2F( BChr( 0 ) + BChr( 0 ) + BChr( 128 ) ) < 0.000001, .T. )

   // Bytes after the fourth are ignored
   s_Check( 'Extra bytes ignored', Bin2F( BChr( 0 ) + BChr( 0 ) + BChr( 128 ) + BChr( 63 ) + BChr( 255 ) ), 1 )

   // Infinity and NaN are returned without an error
   s_Check( 'Infinity is above the largest value', Bin2F( cInfinity ) > Bin2F( cMaximum ), .T. )
   s_Check( 'Minus infinity is below the lowest value', Bin2F( cMinusInfinity ) < -Bin2F( cMaximum ), .T. )
   s_Check( 'Infinity round trip', F2Bin( Bin2F( cInfinity ) ), cInfinity )
   s_Check( 'Minus infinity round trip', F2Bin( Bin2F( cMinusInfinity ) ), cMinusInfinity )
   s_Check( 'NaN round trip', F2Bin( Bin2F( cNaN ) ), cNaN )

   s_Check( 'Round trip', Bin2F( F2Bin( -1234.5 ) ), -1234.5 )
   s_Check( 'Single precision only', Bin2F( F2Bin( 16777217 ) ), 16777216 )

   s_Check( 'Expected error: number', s_ErrorCode( {|| Bin2F( 1 ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| Bin2F( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| Bin2F() } ), 1102 )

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
