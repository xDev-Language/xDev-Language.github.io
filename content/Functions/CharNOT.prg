/*
 * $DOC$
 * $NAME$
 * CharNOT()
 *
 * $ONELINER$
 * Invert the bits of the characters in a string with a binary NOT
 *
 * $SYNTAX$
 * CharNOT( cString ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change. Given with `@`, it also gets the result.
 *
 * $RETURNS$
 * A string of the same length.
 *
 * $DESCRIPTION$
 * CharNOT() turns each bit on when it was off, and off when it was on. The
 * code of each byte becomes 255 minus the old code. The same call done twice
 * gives the old string back.
 *
 * $NOTES$
 * The result is a string of bytes and not text for the screen.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharNOT( CharNOT( "123ABCabc" ) ) OK
 * Asc( CharNOT( Chr( 0 ) ) )        OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharAND(), CharOR(), CharXOR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharNOT( CharNOT( "123ABCabc" ) ) ', CharNOT( CharNOT( "123ABCabc" ) ), "123ABCabc" )
   Check( 'BAsc( CharNOT( Chr( 0 ) ) )       ', BAsc( CharNOT( Chr( 0 ) ) ), 255 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
