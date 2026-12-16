/*
 * $DOC$
 * $NAME$
 * RemAll()
 *
 * $ONELINER$
 * Delete a specified character from both sides of a string
 *
 * $SYNTAX$
 * RemAll( cString, [xChar] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `xChar`: the character to remove, as a string or a code. The default is a
 * space.
 *
 * $RETURNS$
 * The string without this character at its beginning and end.
 *
 * $DESCRIPTION$
 * RemAll() is AllTrim() for any character. It works from both ends and stops
 * at the first other character, so characters inside the string stay.
 *
 * CharRem() removes a character everywhere.
 *
 * $NOTES$
 * Of a longer `xChar` only the first character is used.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * RemAll( "  xDev  " )           OK
 * RemAll( "***Total***", "*" )   OK
 * RemAll( "--42--", Asc( "-" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AllTrim(), CharRem(), RemLeft(), RemRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'RemAll( "  xDev  " )           ', RemAll( "  xDev  " ), "xDev" )
   Check( 'RemAll( "***Total***", "*" )   ', RemAll( "***Total***", "*" ), "Total" )
   Check( 'RemAll( "--42--", Asc( "-" ) ) ', RemAll( "--42--", Asc( "-" ) ), "42" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
