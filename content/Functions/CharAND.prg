/*
 * $DOC$
 * $NAME$
 * CharAND()
 *
 * $ONELINER$
 * Combine the characters of two strings with a binary AND
 *
 * $SYNTAX$
 * CharAND( cString1, cString2 ) --> cResult
 *
 * $ARGUMENTS$
 * `cString1`: the string to change. Given with `@`, it also gets the result.
 *
 * `cString2`: the mask. When it is shorter, it repeats.
 *
 * $RETURNS$
 * A string as long as `cString1`.
 *
 * $DESCRIPTION$
 * CharAND() compares the bits of the characters at the same place. A bit of
 * the result is on when it is on in both. So the mask tells which bits stay,
 * and a 0 bit in the mask turns a bit off.
 *
 * The mask `BChr( 223 )` turns off bit 5, which makes lower case ASCII
 * letters upper case.
 *
 * $NOTES$
 * CharAND() works on bytes. A letter outside ASCII has more than one byte,
 * so the result is then not text. For a byte from 128 up use BChr(), because
 * Chr() gives two bytes there.
 *
 * An empty `cString2` changes nothing.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharAND( "123abc   ", "123" ) OK
 * CharAND( "xdev", Chr( 223 ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BChr(), CharNOT(), CharOR(), CharXOR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharAND( "123abc   ", "123" )  ', CharAND( "123abc   ", "123" ), '123!"#   ' )
   Check( 'CharAND( "xdev", BChr( 223 ) ) ', CharAND( "xdev", BChr( 223 ) ), "XDEV" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
