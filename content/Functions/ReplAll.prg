/*
 * $DOC$
 * $NAME$
 * ReplAll()
 *
 * $ONELINER$
 * Replace a specified character on both sides of a string
 *
 * $SYNTAX$
 * ReplAll( cString, xReplace, [xSearch] ) --> cResult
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
 * The string with this character replaced at its beginning and end. The
 * length stays the same.
 *
 * $DESCRIPTION$
 * ReplAll() works from both ends and stops at the first other character.
 * The same characters inside the string stay, which is the difference from
 * CharRepl().
 *
 * RemAll() removes the characters instead.
 *
 * $NOTES$
 * Of a longer `xReplace` or `xSearch` only the first character is used.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ReplAll( "  42  ", "*" )      OK
 * ReplAll( "--42--", " ", "-" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharRepl(), RemAll(), ReplLeft(), ReplRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'ReplAll( "  42  ", "*" )      ', ReplAll( "  42  ", "*" ), "**42**" )
   Check( 'ReplAll( "--42--", " ", "-" ) ', ReplAll( "--42--", " ", "-" ), "  42  " )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
