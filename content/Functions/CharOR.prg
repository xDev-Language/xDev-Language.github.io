/*
 * $DOC$
 * $NAME$
 * CharOR()
 *
 * $ONELINER$
 * Combine the characters of two strings with a binary OR
 *
 * $SYNTAX$
 * CharOR( cString1, cString2 ) --> cResult
 *
 * $ARGUMENTS$
 * `cString1`: the string to change. Given with `@`, it also gets the result.
 *
 * `cString2`: the bits to turn on. When it is shorter, it repeats.
 *
 * $RETURNS$
 * A string as long as `cString1`.
 *
 * $DESCRIPTION$
 * CharOR() compares the bits of the characters at the same place. A bit of
 * the result is on when it is on in one of them or in both.
 *
 * A space has only bit 5 on. `CharOR( cString, " " )` turns it on, which
 * makes upper case ASCII letters lower case.
 *
 * $NOTES$
 * CharOR() works on bytes. A letter outside ASCII has more than one byte,
 * so the result is then not text.
 *
 * An empty `cString2` changes nothing.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharOR( "XDEV", " " ) OK
 * CharOR( "xdev", " " ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharAND(), CharNOT(), CharXOR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharOR( "XDEV", " " ) ', CharOR( "XDEV", " " ), "xdev" )
   Check( 'CharOR( "xdev", " " ) ', CharOR( "xdev", " " ), "xdev" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
