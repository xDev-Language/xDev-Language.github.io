/*
 * $DOC$
 * $NAME$
 * StrToHex()
 *
 * $ONELINER$
 * Write the bytes of a string as hexadecimal digits
 *
 * $SYNTAX$
 * StrToHex( cString, [cSeparator] ) --> cHexString
 *
 * $ARGUMENTS$
 * `cString`: the string to convert. It may contain any bytes, including
 * Chr(0) and bytes above 127.
 *
 * `cSeparator`: an optional string put between the pairs of digits. It may
 * be longer than one character. When it is missing, NIL or not a string, the
 * pairs follow each other without a separator.
 *
 * $RETURNS$
 * A string with two upper case hexadecimal digits 0..9 and A..F for every
 * byte of `cString`. An empty `cString` gives an empty string.
 *
 * $DESCRIPTION$
 * StrToHex() works on bytes, not on characters. A UTF-8 character made of
 * several bytes gives several pairs of digits: "ą" gives "C485" and "€"
 * gives "E282AC". The length of the result is twice BLen( `cString` ) plus
 * the separators.
 *
 * The digits A..F are always upper case. The separator is written only
 * between two pairs, never before the first pair or after the last one, so
 * a string of one byte never contains the separator.
 *
 * HexToStr() performs the reverse conversion. It skips every character that
 * is not a hexadecimal digit, so it also reads the result written with a
 * separator. HexToStr( StrToHex( cString ) ) gives `cString` again.
 *
 * $NOTES$
 * `cString` that is missing, NIL or not a string raises argument error 1102.
 * A `cSeparator` that is not a string raises no error, it is ignored.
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
 * HexToStr(), HexToNum(), NumToHex(), Base64Encode(), BChr(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Letters', StrToHex( "ABC" ), "414243" )
   s_Check( 'Mixed case text', StrToHex( "xDev" ), "78446576" )
   s_Check( 'Upper case digits', StrToHex( BChr( 255 ) + BChr( 171 ) ), "FFAB" )
   s_Check( 'Control bytes', StrToHex( Chr( 0 ) + Chr( 10 ) ), "000A" )
   s_Check( 'UTF-8 two bytes', StrToHex( "ą" ), "C485" )
   s_Check( 'UTF-8 three bytes', StrToHex( "€" ), "E282AC" )
   s_Check( 'Same as BChr()', StrToHex( "ą" ), StrToHex( BChr( 196 ) + BChr( 133 ) ) )
   s_Check( 'Space separator', StrToHex( "abc", " " ), "61 62 63" )
   s_Check( 'Colon separator', StrToHex( "xDev", ":" ), "78:44:65:76" )
   s_Check( 'Long separator', StrToHex( "AB", ", " ), "41, 42" )
   s_Check( 'One byte, no separator', StrToHex( "A", "-" ), "41" )
   s_Check( 'Empty separator', StrToHex( "AB", "" ), "4142" )
   s_Check( 'NIL separator', StrToHex( "AB", NIL ), "4142" )
   s_Check( 'Numeric separator ignored', StrToHex( "AB", 1 ), "4142" )
   s_Check( 'Empty string', StrToHex( "" ), "" )
   s_Check( 'Empty string with separator', StrToHex( "", "-" ), "" )
   s_Check( 'Length in bytes', Len( StrToHex( "żółw" ) ), 2 * BLen( "żółw" ) )
   s_Check( 'Round trip', HexToStr( StrToHex( "żółw" ) ), "żółw" )
   s_Check( 'Round trip with separator', HexToStr( StrToHex( "żółw", " " ) ), "żółw" )

   s_Check( 'Expected argument error: number', s_ErrorCode( {|| StrToHex( 65 ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| StrToHex( NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| StrToHex() } ), 1102 )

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
