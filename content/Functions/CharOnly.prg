/*
 * $DOC$
 * $NAME$
 * CharOnly()
 *
 * $ONELINER$
 * Remove all characters but the specified ones from a string
 *
 * $SYNTAX$
 * CharOnly( cRemaining, cString ) --> cResult
 *
 * $ARGUMENTS$
 * `cRemaining`: the characters to keep, in any order.
 *
 * `cString`: the string to read.
 *
 * $RETURNS$
 * The string with only these characters left.
 *
 * $DESCRIPTION$
 * CharOnly() cleans a text that people write in many ways. A tax or phone
 * number with spaces and dashes becomes plain digits with
 * `CharOnly( "0123456789", cNip )`.
 *
 * CharRem() does the opposite: it removes the listed characters.
 *
 * $NOTES$
 * The list comes first, then the string.
 *
 * Upper and lower case letters are different characters.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharOnly( "0123456789", cNip ) OK
 * CharOnly( "an", "banana" )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharNoList(), CharRem(), CharRepl()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cNip := "NIP: 526-000-12-46"

   Check( 'CharOnly( "0123456789", cNip ) ', CharOnly( "0123456789", cNip ), "5260001246" )
   Check( 'CharOnly( "an", "banana" )     ', CharOnly( "an", "banana" ), "anana" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
