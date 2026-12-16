/*
 * $DOC$
 * $NAME$
 * RangeRepl()
 *
 * $ONELINER$
 * Replace character(s) within a specified range of characters
 *
 * $SYNTAX$
 * RangeRepl( xRangeStart, xRangeEnd, cString, cReplace ) --> cResult
 *
 * $ARGUMENTS$
 * `xRangeStart`: the first character of the range, as a string or a code.
 *
 * `xRangeEnd`: the last character of the range, as a string or a code.
 *
 * `cString`: the string to change. Given with `@`, it also gets the result.
 *
 * `cReplace`: the new character. Of a longer string only the first character
 * is used.
 *
 * $RETURNS$
 * The string with the characters of the range replaced.
 *
 * $DESCRIPTION$
 * A range is all the characters with the codes from the first one to the
 * last one. RangeRepl() writes the same character over each of them. It can
 * hide the digits of a number or put spaces in place of control characters.
 *
 * When the first code is greater than the last one, the range is turned
 * over: the characters from the first code up and those from 0 to the last
 * code are replaced.
 *
 * $NOTES$
 * A range that is not given by strings or numbers, `cString` that is not a
 * string or an empty `cReplace` raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * RangeRepl( Chr( 0 ), Chr( 31 ), cText, "." )  OK
 * RangeRepl( "", Chr( 65 ), "123400", "0" )     OK
 * RangeRepl( "0", "8", "0212 - 78 67 43", "9" ) OK
 * RangeRepl( 91, 64, "A()&BC/?D", "-" )         OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharRepl(), PosRange(), RangeRem()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "a" + Chr( 5 ) + "b" + Chr( 9 )

   Check( 'RangeRepl( Chr( 0 ), Chr( 31 ), cText, "." )  ', RangeRepl( Chr( 0 ), Chr( 31 ), cText, "." ), "a.b." )
   Check( 'RangeRepl( "", Chr( 65 ), "123400", "0" )     ', RangeRepl( "", Chr( 65 ), "123400", "0" ), "000000" )
   Check( 'RangeRepl( "0", "8", "0212 - 78 67 43", "9" ) ', RangeRepl( "0", "8", "0212 - 78 67 43", "9" ), "9999 - 99 99 99" )
   Check( 'RangeRepl( 91, 64, "A()&BC/?D", "-" )         ', RangeRepl( 91, 64, "A()&BC/?D", "-" ), "A---BC--D" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
