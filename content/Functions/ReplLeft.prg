/*
 * $DOC$
 * $NAME$
 * ReplLeft()
 *
 * $ONELINER$
 * Replace a specified character on the left side of a string
 *
 * $SYNTAX$
 * ReplLeft( cString, xReplace, [xSearch] ) --> cResult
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
 * The string with this character replaced at its beginning. The length stays
 * the same.
 *
 * $DESCRIPTION$
 * ReplLeft() stops at the first other character. It turns leading spaces
 * into zeros or stars: `ReplLeft( Str( 42, 6 ), "0" )` is `"000042"`.
 *
 * $NOTES$
 * Of a longer `xReplace` or `xSearch` only the first character is used.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ReplLeft( Str( nInvoice, 6 ), "0" ) OK
 * ReplLeft( "xDev", "0" )             OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharRepl(), RemLeft(), ReplAll(), ReplRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nInvoice := 42

   Check( 'ReplLeft( Str( nInvoice, 6 ), "0" ) ', ReplLeft( Str( nInvoice, 6 ), "0" ), "000042" )
   Check( 'ReplLeft( "xDev", "0" )             ', ReplLeft( "xDev", "0" ), "xDev" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
