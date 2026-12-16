/*
 * $DOC$
 * $NAME$
 * PosDiff()
 *
 * $ONELINER$
 * Search the first position where two character strings differ
 *
 * $SYNTAX$
 * PosDiff( cString1, cString2, [nSkipChars] ) --> nPos
 *
 * $ARGUMENTS$
 * `cString1`, `cString2`: the strings to compare.
 *
 * `nSkipChars`: how many characters at the beginning to pass over, 0 by
 * default.
 *
 * $RETURNS$
 * The first position where the strings differ. 0 when they are the same.
 *
 * $DESCRIPTION$
 * PosDiff() shows the place of a difference, not only that there is one.
 * With `nSkipChars` set to the last result it finds the next one.
 *
 * When one string is the beginning of the other one, the result is the first
 * position past the shorter one.
 *
 * $NOTES$
 * The position counts characters, not bytes. Upper and lower case letters
 * are different.
 *
 * `cString1` or `cString2` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosDiff( cString1, cString2 ) OK
 * PosDiff( "AB", "ABC" )        OK
 * PosDiff( "AB", "AB" )         OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * PosEqual(), StrDiff()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cString1 := "X23AB$/A"
   LOCAL cString2 := "X23A8$/A"

   Check( 'PosDiff( cString1, cString2 ) ', PosDiff( cString1, cString2 ), 5 )
   Check( 'PosDiff( "AB", "ABC" )        ', PosDiff( "AB", "ABC" ), 3 )
   Check( 'PosDiff( "AB", "AB" )         ', PosDiff( "AB", "AB" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
