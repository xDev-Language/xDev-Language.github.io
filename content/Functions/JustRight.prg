/*
 * $DOC$
 * $NAME$
 * JustRight()
 *
 * $ONELINER$
 * Justify the characters of a string to the right
 *
 * $SYNTAX$
 * JustRight( cString, [xChar] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `xChar`: the character to move, as a string or a code. The default is a
 * space.
 *
 * $RETURNS$
 * The string with the characters from its end moved to its beginning. The
 * length stays the same.
 *
 * $DESCRIPTION$
 * JustRight() aligns a text to the right inside its field. It takes the
 * spaces behind the text and puts them in front of it. JustLeft() does the
 * reverse.
 *
 * $NOTES$
 * RTrim() removes the spaces, so the string gets shorter.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * JustRight( "xDev   " )    OK
 * JustRight( "42--", "-" )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Center(), JustLeft(), PadLeft(), RTrim()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'JustRight( "xDev   " )    ', JustRight( "xDev   " ), "   xDev" )
   Check( 'JustRight( "42--", "-" )  ', JustRight( "42--", "-" ), "--42" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
