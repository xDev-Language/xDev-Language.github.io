/*
 * $DOC$
 * $NAME$
 * Base64Decode()
 *
 * $ONELINER$
 * Decode Base64 text into a string of bytes
 *
 * $SYNTAX$
 * Base64Decode( cBase64 ) --> cString
 *
 * $ARGUMENTS$
 * `cBase64`: the Base64 text to decode. It may contain line breaks, spaces
 * and other characters outside the Base64 alphabet.
 *
 * $RETURNS$
 * The decoded bytes as a string. It may contain any bytes, including
 * Chr(0) and bytes above 127. Text without any Base64 character gives an
 * empty string.
 *
 * $DESCRIPTION$
 * Base64Decode() reads `cBase64` from left to right. Every character of
 * the alphabet A..Z, a..z, 0..9, "+" and "/" gives six bits, and every
 * complete group of eight bits gives one byte of the result.
 *
 * The URL variant of the alphabet is also accepted: "-" is read as "+" and
 * "_" as "/". Both alphabets may even be mixed in one text.
 *
 * Every other character is skipped without an error. Line breaks, spaces
 * and tabs can therefore appear anywhere, for example in text split into
 * lines of fixed length.
 *
 * Decoding stops at the first "=". The padding at the end is not required:
 * "Zm8" gives the same "fo" as "Zm8=". Any text after the first "=" is
 * ignored, so "Zg==Zm9v" gives only "f".
 *
 * The input is not validated. Bits left over at the end, fewer than eight,
 * are dropped even when they are not zero, and a single character alone
 * gives an empty string. Invalid input therefore never raises an error,
 * it gives a shorter result or an empty string.
 *
 * The result is a byte string. Bytes of UTF-8 characters give the
 * characters again, and binary data is returned unchanged. Base64Encode()
 * performs the reverse conversion. To decode into a file, use
 * Base64DecodeFile().
 *
 * $NOTES$
 * `cBase64` that is missing, NIL or not a string raises argument error
 * 1102.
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
 * Base64Encode(), Base64DecodeFile(), HexToStr(), UUDecode(), BChr(), BLen()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Letters', Base64Decode( "QUJD" ), "ABC" )
   s_Check( 'Six bytes', Base64Decode( "Zm9vYmFy" ), "foobar" )
   s_Check( 'Padding of two', Base64Decode( "Zg==" ), "f" )
   s_Check( 'Padding of one', Base64Decode( "Zm8=" ), "fo" )
   s_Check( 'Padding missing', Base64Decode( "Zm8" ), "fo" )
   s_Check( 'Line break', Base64Decode( "Zm9v" + Chr( 13 ) + Chr( 10 ) + "YmFy" ), "foobar" )
   s_Check( 'Spaces', Base64Decode( " Zm9v YmFy " ), "foobar" )
   s_Check( 'Stop at padding', Base64Decode( "Zg==Zm9v" ), "f" )
   s_Check( 'Non-zero bits dropped', Base64Decode( "Zh==" ), "f" )
   s_Check( 'Single character', Base64Decode( "Q" ), "" )
   s_Check( 'Invalid characters only', Base64Decode( "!!!!" ), "" )
   s_Check( 'Only padding', Base64Decode( "====" ), "" )
   s_Check( 'Empty string', Base64Decode( "" ), "" )
   s_Check( 'Zero bytes', Base64Decode( "AAAA" ), Replicate( Chr( 0 ), 3 ) )
   s_Check( 'High bytes', Base64Decode( "//79" ), BChr( 255 ) + BChr( 254 ) + BChr( 253 ) )
   s_Check( 'Standard alphabet', Base64Decode( "+/8=" ), BChr( 251 ) + BChr( 255 ) )
   s_Check( 'URL alphabet', Base64Decode( "-_8" ), BChr( 251 ) + BChr( 255 ) )
   s_Check( 'Byte count', BLen( Base64Decode( "//79" ) ), 3 )
   s_Check( 'UTF-8 character', Base64Decode( "xIU=" ), "ą" )
   s_Check( 'Round trip text', Base64Decode( Base64Encode( "żółw" ) ), "żółw" )
   s_Check( 'Round trip bytes', Base64Decode( Base64Encode( BChr( 128 ) + Chr( 0 ) + BChr( 255 ) ) ), BChr( 128 ) + Chr( 0 ) + BChr( 255 ) )

   s_Check( 'Expected argument error: number', s_ErrorCode( {|| Base64Decode( 65 ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| Base64Decode( NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| Base64Decode() } ), 1102 )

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
