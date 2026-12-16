/*
 * $DOC$
 * $NAME$
 * CharOne()
 *
 * $ONELINER$
 * Remove duplicate adjacent characters from a string
 *
 * $SYNTAX$
 * CharOne( [cDelete], cString ) --> cResult
 *
 * $ARGUMENTS$
 * `cDelete`: the characters that must not repeat. Without it all of them.
 *
 * `cString`: the string to change.
 *
 * $RETURNS$
 * The string in which a run of the same character is one character.
 *
 * $DESCRIPTION$
 * `CharOne( " ", cString )` is the usual way to clean a text with too many
 * spaces between the words.
 *
 * Only characters that stand next to each other are removed. CharList()
 * removes every second occurrence anywhere.
 *
 * $NOTES$
 * With one argument the argument is `cString` and double letters in words
 * are lost too: `"bookkeeper"` becomes `"bokeper"`.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharOne( "a  b   c" )             OK
 * CharOne( "bookkeeper" )           OK
 * CharOne( " ", "Hello   world!!" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AllTrim(), CharList(), CharRem()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharOne( "a  b   c" )             ', CharOne( "a  b   c" ), "a b c" )
   Check( 'CharOne( "bookkeeper" )           ', CharOne( "bookkeeper" ), "bokeper" )
   Check( 'CharOne( " ", "Hello   world!!" ) ', CharOne( " ", "Hello   world!!" ), "Hello world!!" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
