/*
 * $DOC$
 * $NAME$
 * HexToStr()
 *
 * $ONELINER$
 * Build a string of bytes from pairs of hexadecimal digits
 *
 * $SYNTAX$
 * HexToStr( cHexString ) --> cString
 *
 * $ARGUMENTS$
 * `cHexString`: a string with hexadecimal digits 0..9, A..F or a..f. Other
 * characters may appear between the digits.
 *
 * $RETURNS$
 * A string with one byte for every pair of digits. It may contain any
 * bytes, including Chr(0) and bytes above 127. An empty `cHexString` or a
 * string without any hexadecimal digit gives an empty string.
 *
 * $DESCRIPTION$
 * HexToStr() reads `cHexString` from left to right and takes only the
 * hexadecimal digits. The first digit of a pair is the high half of the
 * byte and the second digit is the low half. Upper and lower case digits
 * are equal.
 *
 * Every character that is not a hexadecimal digit is skipped. Spaces,
 * colons, dashes, line breaks and any other separators are therefore
 * accepted, also mixed in one string, and the result of StrToHex() written
 * with a separator is read back correctly.
 *
 * Skipping does not check where the separators are. A digit before and a
 * digit after an invalid character form one pair: "4G1" gives "A". A prefix
 * such as "0x" is not recognized either. Its 0 is read as a digit, so
 * "0x41" gives Chr(4), and the last 1 is dropped.
 *
 * When the number of digits is odd, the last digit has no partner and is
 * dropped without an error: "41424" gives "AB".
 *
 * The result is a byte string. Bytes of a UTF-8 character give the
 * character again: HexToStr( "C485" ) is "ą". Bytes that do not form valid
 * UTF-8 are returned unchanged, so the function is also suitable for
 * binary data. StrToHex() performs the reverse conversion.
 *
 * $NOTES$
 * `cHexString` that is missing, NIL or not a string raises argument error
 * 1102. Invalid characters, an odd number of digits or an empty string do
 * not raise an error.
 * The example catches deliberate argument errors and verifies their error
 * codes. A missing or different error fails the check.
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
 * StrToHex(), HexToNum(), NumToHex(), Base64Decode(), BChr(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Letters', HexToStr( "414243" ), "ABC" )
   s_Check( 'Lower case digits', HexToStr( "6a6b" ), "jk" )
   s_Check( 'Mixed case digits', HexToStr( "6A6b" ), "jk" )
   s_Check( 'Space separators', HexToStr( "41 42 43" ), "ABC" )
   s_Check( 'Mixed separators', HexToStr( "41 42:43-44" ), "ABCD" )
   s_Check( 'Line breaks', HexToStr( "4142" + Chr( 13 ) + Chr( 10 ) + "4344" ), "ABCD" )
   s_Check( 'Odd length', HexToStr( "41424" ), "AB" )
   s_Check( 'Single digit', HexToStr( "4" ), "" )
   s_Check( 'Invalid digit skipped', HexToStr( "4G1" ), "A" )
   s_Check( 'Prefix not recognized', HexToStr( "0x41" ), Chr( 4 ) )
   s_Check( 'No hex digits', HexToStr( "xyz" ), "" )
   s_Check( 'Empty string', HexToStr( "" ), "" )
   s_Check( 'Zero byte', HexToStr( "00" ), Chr( 0 ) )
   s_Check( 'Binary bytes', HexToStr( "FF00AB" ), BChr( 255 ) + Chr( 0 ) + BChr( 171 ) )
   s_Check( 'Byte count', BLen( HexToStr( "FF00AB" ) ), 3 )
   s_Check( 'UTF-8 character', HexToStr( "C485" ), "ą" )
   s_Check( 'UTF-8 bytes', HexToStr( "C485" ), BChr( 196 ) + BChr( 133 ) )
   s_Check( 'Round trip text', HexToStr( StrToHex( "żółw" ) ), "żółw" )
   s_Check( 'Round trip bytes', HexToStr( StrToHex( BChr( 128 ) + BChr( 255 ), " " ) ), BChr( 128 ) + BChr( 255 ) )

   s_Check( 'Expected argument error: number', s_ErrorCode( {|| HexToStr( 65 ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| HexToStr( NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| HexToStr() } ), 1102 )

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
