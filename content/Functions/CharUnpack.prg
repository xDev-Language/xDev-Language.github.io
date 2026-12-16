/*
 * $DOC$
 * $NAME$
 * CharUnpack()
 *
 * $ONELINER$
 * Uncompress a string compressed with CharPack()
 *
 * $SYNTAX$
 * CharUnpack( cCompressed ) --> cUncompressed
 *
 * $ARGUMENTS$
 * `cCompressed`: a string from CharPack().
 *
 * $RETURNS$
 * The old string. An empty string when `cCompressed` does not come from
 * CharPack() or is damaged.
 *
 * $DESCRIPTION$
 * CharUnpack() is the reverse of CharPack(). The result is the same, byte
 * for byte, as the string that was packed.
 *
 * $NOTES$
 * A packed empty string also gives an empty string.
 *
 * `cCompressed` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharUnpack( CharPack( cText ) )    OK
 * CharUnpack( CharPack( "abcabc" ) ) OK
 * CharUnpack( "not packed" )         OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharPack()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "Hello" + Space( 50 ) + "World"

   Check( 'CharUnpack( CharPack( cText ) )    ', CharUnpack( CharPack( cText ) ), cText )
   Check( 'CharUnpack( CharPack( "abcabc" ) ) ', CharUnpack( CharPack( "abcabc" ) ), "abcabc" )
   Check( 'CharUnpack( "not packed" )         ', CharUnpack( "not packed" ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
