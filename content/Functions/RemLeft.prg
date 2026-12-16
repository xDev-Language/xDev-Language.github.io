/*
 * $DOC$
 * $NAME$
 * RemLeft()
 *
 * $ONELINER$
 * Delete a specified character from the left side of a string
 *
 * $SYNTAX$
 * RemLeft( cString, [xChar] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `xChar`: the character to remove, as a string or a code. The default is a
 * space.
 *
 * $RETURNS$
 * The string without this character at its beginning.
 *
 * $DESCRIPTION$
 * RemLeft() is LTrim() for any character. `RemLeft( cNumber, "0" )` removes
 * the leading zeros. It stops at the first other character.
 *
 * $NOTES$
 * Of a longer `xChar` only the first character is used.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * RemLeft( "000123", "0" ) OK
 * RemLeft( "   xDev" )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CountLeft(), LTrim(), RemAll(), ReplLeft()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'RemLeft( "000123", "0" ) ', RemLeft( "000123", "0" ), "123" )
   Check( 'RemLeft( "   xDev" )     ', RemLeft( "   xDev" ), "xDev" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
