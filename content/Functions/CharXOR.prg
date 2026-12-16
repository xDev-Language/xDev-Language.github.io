/*
 * $DOC$
 * $NAME$
 * CharXOR()
 *
 * $ONELINER$
 * Combine the characters of two strings with a binary XOR
 *
 * $SYNTAX$
 * CharXOR( cString1, cString2 ) --> cResult
 *
 * $ARGUMENTS$
 * `cString1`: the string to change. Given with `@`, it also gets the result.
 *
 * `cString2`: the key. When it is shorter, it repeats.
 *
 * $RETURNS$
 * A string as long as `cString1`.
 *
 * $DESCRIPTION$
 * CharXOR() compares the bits of the characters at the same place. A bit of
 * the result is on when the two bits differ.
 *
 * The same call done twice gives the old string back. So one key hides a
 * text and shows it again.
 *
 * $NOTES$
 * This only hides a text from a quick look. It does not protect passwords or
 * other secrets.
 *
 * The result is a string of bytes and not text for the screen.
 *
 * An empty `cString2` changes nothing.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharXOR( cSecret, cKey )               OK
 * cSecret == "Meet at noon"              OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharAND(), CharNOT(), CharOR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cKey    := "xDev"
   LOCAL cSecret := CharXOR( "Meet at noon", cKey )

   Check( 'CharXOR( cSecret, cKey )               ', CharXOR( cSecret, cKey ), "Meet at noon" )
   Check( 'cSecret == "Meet at noon"              ', cSecret == "Meet at noon", .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
