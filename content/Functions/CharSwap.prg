/*
 * $DOC$
 * $NAME$
 * CharSwap()
 *
 * $ONELINER$
 * Exchange adjacent characters in a string
 *
 * $SYNTAX$
 * CharSwap( cString ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * $RETURNS$
 * A string of the same length.
 *
 * $DESCRIPTION$
 * CharSwap() exchanges the characters 1 and 2, then 3 and 4, and so on. The
 * last character of a string with an odd length stays. The same call done
 * twice gives the old string back.
 *
 * $NOTES$
 * The pairs are pairs of characters, not of bytes.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharSwap( "badc" ) OK
 * CharSwap( "abc" )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharMirr(), CharMix()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharSwap( "badc" ) ', CharSwap( "badc" ), "abcd" )
   Check( 'CharSwap( "abc" )  ', CharSwap( "abc" ), "bac" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
