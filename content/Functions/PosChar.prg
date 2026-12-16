/*
 * $DOC$
 * $NAME$
 * PosChar()
 *
 * $ONELINER$
 * Replace a single character at a specified position in a string
 *
 * $SYNTAX$
 * PosChar( cString, xChar, [nPos] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change. Given with `@`, it also gets the result.
 *
 * `xChar`: the new character, as a string or a code.
 *
 * `nPos`: the position of the character to replace. By default the last one.
 *
 * $RETURNS$
 * The string with one character replaced.
 *
 * $DESCRIPTION$
 * PosChar() writes one character over another one. PosRepl() does it for
 * more characters.
 *
 * $NOTES$
 * The position counts characters, not bytes. A position outside the string
 * changes nothing.
 *
 * `cString` that is not a string, or `xChar` that is not a string or a
 * number, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosChar( "ABCDEF", "X", 3 ) OK
 * PosChar( "ABCDEF", "X" )    OK
 * PosChar( @cVar, "X" )       OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * PosDel(), PosIns(), PosRepl()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cVar := "ABCDEF"

   Check( 'PosChar( "ABCDEF", "X", 3 ) ', PosChar( "ABCDEF", "X", 3 ), "ABXDEF" )
   Check( 'PosChar( "ABCDEF", "X" )    ', PosChar( "ABCDEF", "X" ), "ABCDEX" )

   PosChar( @cVar, "X" )
   Check( 'PosChar( @cVar, "X" )       ', cVar, "ABCDEX" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
