/*
 * $DOC$
 * $NAME$
 * RangeRem()
 *
 * $ONELINER$
 * Delete character(s) within a specified range of characters
 *
 * $SYNTAX$
 * RangeRem( xRangeStart, xRangeEnd, cString ) --> cResult
 *
 * $ARGUMENTS$
 * `xRangeStart`: the first character of the range, as a string or a code.
 *
 * `xRangeEnd`: the last character of the range, as a string or a code.
 *
 * `cString`: the string to change.
 *
 * $RETURNS$
 * The string without the characters of the range.
 *
 * $DESCRIPTION$
 * A range is all the characters with the codes from the first one to the
 * last one. RangeRem() removes them everywhere. With `"0"` and `"9"` it
 * removes the digits, with 0 and 31 the control characters.
 *
 * When the first code is greater than the last one, the range is turned
 * over: the characters from the first code up and those from 0 to the last
 * code are removed.
 *
 * $NOTES$
 * CharRem() removes single characters that do not stand side by side.
 *
 * A range that is not given by strings or numbers, or `cString` that is not
 * a string, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * RangeRem( 0, 31, cText )                 OK
 * RangeRem( 91, 64, "A()&BC/?D" )          OK
 * RangeRem( "0", "9", "Tel. 601 234 567" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharRem(), PosRange(), RangeRepl()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "a" + Chr( 5 ) + "b" + Chr( 9 )

   Check( 'RangeRem( 0, 31, cText )                 ', RangeRem( 0, 31, cText ), "ab" )
   Check( 'RangeRem( 91, 64, "A()&BC/?D" )          ', RangeRem( 91, 64, "A()&BC/?D" ), "ABCD" )
   Check( 'RangeRem( "0", "9", "Tel. 601 234 567" ) ', RangeRem( "0", "9", "Tel. 601 234 567" ), "Tel.   " )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
