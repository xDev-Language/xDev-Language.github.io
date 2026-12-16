/*
 * $DOC$
 * $NAME$
 * Base64Encode()
 *
 * $ONELINER$
 * Encode the bytes of a string in Base64
 *
 * $SYNTAX$
 * Base64Encode( cString, [nBytes] ) --> cBase64
 *
 * $ARGUMENTS$
 * `cString`: the string to encode. It may contain any bytes, including
 * Chr(0) and bytes above 127.
 *
 * `nBytes`: an optional number of bytes to encode from the beginning of
 * `cString`. It is used only when it is a number from 0 to
 * BLen( `cString` ) - 1. A missing, negative, larger or non-numeric value
 * encodes the whole string.
 *
 * $RETURNS$
 * The Base64 text, made of the letters A..Z and a..z, the digits 0..9, the
 * characters "+" and "/", and the padding character "=". An empty string
 * gives an empty string.
 *
 * $DESCRIPTION$
 * Base64Encode() turns every group of three bytes into four characters of
 * the standard Base64 alphabet. When the last group has only one or two
 * bytes, the result is completed with "==" or "=", so its length is always
 * a multiple of four: four characters for every started group of three
 * bytes. 100 bytes give 136 characters.
 *
 * The function works on bytes, not on characters. A UTF-8 character is
 * encoded through its bytes, and `nBytes` counts bytes as well.
 *
 * The result is written in one line. No line breaks are inserted, however
 * long the text is. When a format needs lines of limited length, split the
 * result. Base64Decode() skips line breaks.
 *
 * Base64Decode() performs the reverse conversion. To encode a whole file,
 * use Base64EncodeFile().
 *
 * $NOTES$
 * `cString` that is missing, NIL or not a string raises argument error
 * 1102. `nBytes` never raises an error, an unusable value is ignored.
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
 * Base64Decode(), Base64EncodeFile(), StrToHex(), UUEncode(), BChr(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cLong := Base64Encode( Replicate( "a", 100 ) )

   s_Check( 'Empty string', Base64Encode( "" ), "" )
   s_Check( 'One byte', Base64Encode( "f" ), "Zg==" )
   s_Check( 'Two bytes', Base64Encode( "fo" ), "Zm8=" )
   s_Check( 'Three bytes', Base64Encode( "foo" ), "Zm9v" )
   s_Check( 'Six bytes', Base64Encode( "foobar" ), "Zm9vYmFy" )
   s_Check( 'Text', Base64Encode( "xDev" ), "eERldg==" )
   s_Check( 'Zero bytes', Base64Encode( Replicate( Chr( 0 ), 3 ) ), "AAAA" )
   s_Check( 'High bytes', Base64Encode( BChr( 255 ) + BChr( 254 ) + BChr( 253 ) ), "//79" )
   s_Check( 'Plus and slash', Base64Encode( BChr( 251 ) + BChr( 255 ) ), "+/8=" )
   s_Check( 'UTF-8 character', Base64Encode( "ą" ), "xIU=" )
   s_Check( 'First byte of UTF-8', Base64Encode( "ą", 1 ), "xA==" )
   s_Check( 'Part of string', Base64Encode( "foobar", 3 ), "Zm9v" )
   s_Check( 'Zero bytes requested', Base64Encode( "foo", 0 ), "" )
   s_Check( 'Count too large', Base64Encode( "foo", 10 ), "Zm9v" )
   s_Check( 'Negative count', Base64Encode( "foo", -1 ), "Zm9v" )
   s_Check( 'String count ignored', Base64Encode( "foo", "2" ), "Zm9v" )
   s_Check( 'Long text length', Len( cLong ), 136 )
   s_Check( 'No line breaks', At( Chr( 10 ), cLong ) + At( Chr( 13 ), cLong ), 0 )
   s_Check( 'Round trip text', Base64Decode( Base64Encode( "żółw" ) ), "żółw" )
   s_Check( 'Round trip bytes', Base64Decode( Base64Encode( BChr( 128 ) + Chr( 0 ) + BChr( 255 ) ) ), BChr( 128 ) + Chr( 0 ) + BChr( 255 ) )

   s_Check( 'Expected argument error: number', s_ErrorCode( {|| Base64Encode( 65 ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| Base64Encode( NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| Base64Encode() } ), 1102 )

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
