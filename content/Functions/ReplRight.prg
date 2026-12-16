/*
 * $DOC$
 * $NAME$
 * ReplRight()
 *
 * $ONELINER$
 * Replace a specified character on the right side of a string
 *
 * $SYNTAX$
 * ReplRight( cString, xReplace, [xSearch] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `xReplace`: the new character, as a string or a code.
 *
 * `xSearch`: the character to replace, as a string or a code. The default is
 * a space.
 *
 * $RETURNS$
 * The string with this character replaced at its end. The length stays the
 * same.
 *
 * $DESCRIPTION$
 * ReplRight() reads from the end and stops at the first other character. It
 * fills the free space of a field, for example with dots in a list of
 * prices.
 *
 * $NOTES$
 * Of a longer `xReplace` or `xSearch` only the first character is used.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ReplRight( PadR( "Total", 10 ), "." ) + "42" OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharRepl(), RemRight(), ReplAll(), ReplLeft()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'ReplRight( PadR( "Total", 10 ), "." ) + "42" ', ReplRight( PadR( "Total", 10 ), "." ) + "42", "Total.....42" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
