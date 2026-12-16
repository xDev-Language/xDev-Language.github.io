/*
 * $DOC$
 * $NAME$
 * CharRelRep()
 *
 * $ONELINER$
 * Replace characters if two substrings in two strings have the same position
 *
 * $SYNTAX$
 * CharRelRep( cSearch1, cString1, cSearch2, cString2, cReplace ) --> cResult
 *
 * $ARGUMENTS$
 * `cSearch1`: the characters to find in `cString1`.
 *
 * `cString1`: the first string. It does not change.
 *
 * `cSearch2`: the characters to find in `cString2`.
 *
 * `cString2`: the string to change. Given with `@`, it also gets the result.
 *
 * `cReplace`: the new characters.
 *
 * $RETURNS$
 * `cString2` with the new characters.
 *
 * $DESCRIPTION$
 * The three lists belong together: the first character of each, then the
 * second of each, and so on. Where `cString1` has the character from
 * `cSearch1` and `cString2` at the same place the one from `cSearch2`,
 * `cString2` gets the one from `cReplace`.
 *
 * When `cSearch2` or `cReplace` is shorter than `cSearch1`, its last
 * character is used again.
 *
 * $NOTES$
 * The places count characters, not bytes.
 *
 * An empty `cSearch2` or `cReplace` changes nothing.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharRelRep( "b", "b b b b", "1", "bbb11111", "x" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharRela(), CharRepl()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharRelRep( "b", "b b b b", "1", "bbb11111", "x" ) ', CharRelRep( "b", "b b b b", "1", "bbb11111", "x" ), "bbb1x1x1" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
