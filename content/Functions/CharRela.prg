/*
 * $DOC$
 * $NAME$
 * CharRela()
 *
 * $ONELINER$
 * Test if two substrings in two strings have the same position
 *
 * $SYNTAX$
 * CharRela( cSearch1, cString1, cSearch2, cString2 ) --> nPosition
 *
 * $ARGUMENTS$
 * `cSearch1`: the text to find in `cString1`.
 *
 * `cString1`: the first string.
 *
 * `cSearch2`: the text to find in `cString2`.
 *
 * `cString2`: the second string.
 *
 * $RETURNS$
 * The first position where both texts begin. 0 when there is none.
 *
 * $DESCRIPTION$
 * CharRela() searches two strings that belong together, for example the
 * letters of a line and the colors of these letters. It finds the place
 * where both have what you look for.
 *
 * CharRelRep() also replaces what it finds.
 *
 * $NOTES$
 * The position counts characters, not bytes.
 *
 * An empty search text gives 0.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharRela( "b", "b b b b", "1", "bbb11111" ) OK
 * CharRela( "x", "abc", "y", "abc" )          OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * At(), CharRelRep()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharRela( "b", "b b b b", "1", "bbb11111" ) ', CharRela( "b", "b b b b", "1", "bbb11111" ), 5 )
   Check( 'CharRela( "x", "abc", "y", "abc" )          ', CharRela( "x", "abc", "y", "abc" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
