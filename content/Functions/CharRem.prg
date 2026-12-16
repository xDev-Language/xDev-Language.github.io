/*
 * $DOC$
 * $NAME$
 * CharRem()
 *
 * $ONELINER$
 * Delete specified characters from a string
 *
 * $SYNTAX$
 * CharRem( cDelete, cString ) --> cResult
 *
 * $ARGUMENTS$
 * `cDelete`: the characters to remove, in any order.
 *
 * `cString`: the string to change.
 *
 * $RETURNS$
 * The string without these characters.
 *
 * $DESCRIPTION$
 * CharRem() removes each listed character everywhere in the string. The list
 * is not a word: `"ab"` removes every `a` and every `b`.
 *
 * CharOnly() does the opposite: it keeps the listed characters. To remove a
 * whole word use StrTran().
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
 * CharRem( " -", cPhone )       OK
 * CharRem( "aeiou", "banana" )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharOnly(), CharRepl(), StrTran()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cPhone := "+48 600-100-200"

   Check( 'CharRem( " -", cPhone )       ', CharRem( " -", cPhone ), "+48600100200" )
   Check( 'CharRem( "aeiou", "banana" )  ', CharRem( "aeiou", "banana" ), "bnn" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
