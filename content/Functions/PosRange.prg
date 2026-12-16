/*
 * $DOC$
 * $NAME$
 * PosRange()
 *
 * $ONELINER$
 * Retrieve the position of the first character out of a range found in a string
 *
 * $SYNTAX$
 * PosRange( cRangeStart, cRangeEnd, cString, [lNotInRange], [nSkipChars] ) --> nPos
 *
 * $ARGUMENTS$
 * `cRangeStart`: the first character of the range, as a string or a code.
 *
 * `cRangeEnd`: the last character of the range, as a string or a code.
 *
 * `cString`: the string to search.
 *
 * `lNotInRange`: `.T.` looks for the first character outside the range. The
 * default is `.F.`.
 *
 * `nSkipChars`: how many characters at the beginning to pass over, 0 by
 * default.
 *
 * $RETURNS$
 * The position of the first character found, counted from the beginning of
 * the string. 0 when there is none.
 *
 * $DESCRIPTION$
 * A range is all the characters with the codes from the first one to the
 * last one. `"0"` to `"9"` are the digits, the codes 0 to 31 are the control
 * characters.
 *
 * With `lNotInRange` PosRange() checks a text: 0 means that every character
 * is in the range.
 *
 * $NOTES$
 * Polish letters are not between `"a"` and `"z"`. Use PosAlpha() to look for
 * letters.
 *
 * The position counts characters, not bytes.
 *
 * A range that is not given by strings or numbers, or `cString` that is not
 * a string, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosRange( Chr( 0 ), Chr( 31 ), cInput )       OK
 * PosRange( Chr( 0 ), Chr( 31 ), cInput, .T. )  OK
 * PosRange( "0", "9", "Room 101" )              OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * PosAlpha(), RangeRem(), RangeRepl()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cInput := "abc" + Chr( 9 ) + "def"

   Check( 'PosRange( Chr( 0 ), Chr( 31 ), cInput )       ', PosRange( Chr( 0 ), Chr( 31 ), cInput ), 4 )
   Check( 'PosRange( Chr( 0 ), Chr( 31 ), cInput, .T. )  ', PosRange( Chr( 0 ), Chr( 31 ), cInput, .T. ), 1 )
   Check( 'PosRange( "0", "9", "Room 101" )              ', PosRange( "0", "9", "Room 101" ), 6 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
