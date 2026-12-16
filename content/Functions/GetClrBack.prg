/*
 * $DOC$
 * $NAME$
 * GetClrBack()
 *
 * $ONELINER$
 * Return the background color of a color value
 *
 * $SYNTAX$
 * GetClrBack( cColor ) --> cBackgroundColor
 *
 * $ARGUMENTS$
 * `cColor`: one color value, such as `"W+/B"`.
 *
 * $RETURNS$
 * The part after `/`. An empty string when there is no `/`.
 *
 * $DESCRIPTION$
 * A color value has the foreground, `/` and the background. GetClrBack()
 * gives the background and GetClrFore() the foreground.
 *
 * $NOTES$
 * A color string with several values must be split with GetClrPair() first.
 *
 * `cColor` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * GetClrBack( "W+/B" ) OK
 * GetClrBack( "W" )    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * GetClrFore(), GetClrPair(), SetColor()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'GetClrBack( "W+/B" ) ', GetClrBack( "W+/B" ), "B" )
   Check( 'GetClrBack( "W" )    ', GetClrBack( "W" ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
