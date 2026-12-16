/*
 * $DOC$
 * $NAME$
 * RemRight()
 *
 * $ONELINER$
 * Delete a specified character from the right side of a string
 *
 * $SYNTAX$
 * RemRight( cString, [xChar] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `xChar`: the character to remove, as a string or a code. The default is a
 * space.
 *
 * $RETURNS$
 * The string without this character at its end.
 *
 * $DESCRIPTION$
 * RemRight() is RTrim() for any character. `RemRight( "12.500", "0" )`
 * removes the zeros at the end of a fraction. It stops at the first other
 * character.
 *
 * $NOTES$
 * Of a longer `xChar` only the first character is used.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * RemRight( "12.500", "0" ) OK
 * RemRight( "xDev   " )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CountRight(), RTrim(), RemAll(), ReplRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'RemRight( "12.500", "0" ) ', RemRight( "12.500", "0" ), "12.5" )
   Check( 'RemRight( "xDev   " )     ', RemRight( "xDev   " ), "xDev" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
