/*
 * $DOC$
 * $NAME$
 * PosEqual()
 *
 * $ONELINER$
 * Search the first position where two character strings are equal
 *
 * $SYNTAX$
 * PosEqual( cString1, cString2, [nCompare], [nSkipChars] ) --> nPos
 *
 * $ARGUMENTS$
 * `cString1`, `cString2`: the strings to compare.
 *
 * `nCompare`: how many characters must be the same. By default the length of
 * the shorter string.
 *
 * `nSkipChars`: how many characters at the beginning to pass over, 0 by
 * default.
 *
 * $RETURNS$
 * The first position from which `nCompare` characters are the same in both
 * strings. 0 when there is none.
 *
 * $DESCRIPTION$
 * PosEqual() compares the characters at the same places. `"ABCDE"` and
 * `"XYZDE"` agree from the position 4 for two characters.
 *
 * PosDiff() looks for the first difference.
 *
 * $NOTES$
 * Give `nCompare`. Without it the result is 1 only when one string begins
 * with the other one, and in other cases 0.
 *
 * The numbers count characters, not bytes.
 *
 * `cString1` or `cString2` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosEqual( cString1, cString2 )       OK
 * PosEqual( cString1, cString2, 2 )    OK
 * PosEqual( cString1, cString2, 1, 4 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharRela(), PosDiff()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cString1 := "ABCDEFGHI"
   LOCAL cString2 := "XYZDEKLMN"

   Check( 'PosEqual( cString1, cString2 )       ', PosEqual( cString1, cString2 ), 0 )
   Check( 'PosEqual( cString1, cString2, 2 )    ', PosEqual( cString1, cString2, 2 ), 4 )
   Check( 'PosEqual( cString1, cString2, 1, 4 ) ', PosEqual( cString1, cString2, 1, 4 ), 5 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
