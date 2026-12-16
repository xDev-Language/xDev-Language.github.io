/*
 * $DOC$
 * $NAME$
 * JustLeft()
 *
 * $ONELINER$
 * Justify the characters of a string to the left
 *
 * $SYNTAX$
 * JustLeft( cString, [xChar] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `xChar`: the character to move, as a string or a code. The default is a
 * space.
 *
 * $RETURNS$
 * The string with the characters from its beginning moved to its end. The
 * length stays the same.
 *
 * $DESCRIPTION$
 * JustLeft() aligns a text to the left inside its field. It takes the spaces
 * in front of the text and puts them behind it. JustRight() does the
 * reverse.
 *
 * $NOTES$
 * LTrim() removes the spaces, so the string gets shorter.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * JustLeft( "   xDev" )     OK
 * JustLeft( "--42", "-" )   OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Center(), JustRight(), LTrim(), PadRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'JustLeft( "   xDev" )     ', JustLeft( "   xDev" ), "xDev   " )
   Check( 'JustLeft( "--42", "-" )   ', JustLeft( "--42", "-" ), "42--" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
