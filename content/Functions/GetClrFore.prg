/*
 * $DOC$
 * $NAME$
 * GetClrFore()
 *
 * $ONELINER$
 * Return the foreground color of a color value
 *
 * $SYNTAX$
 * GetClrFore( cColor ) --> cForegroundColor
 *
 * $ARGUMENTS$
 * `cColor`: one color value, such as `"W+/B"`.
 *
 * $RETURNS$
 * The part before `/`. The whole string when there is no `/`.
 *
 * $DESCRIPTION$
 * A color value has the foreground, `/` and the background. GetClrFore()
 * gives the foreground and GetClrBack() the background.
 *
 * $NOTES$
 * A color string with several values must be split with GetClrPair() first.
 *
 * `cColor` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * GetClrFore( "W+/B" )                      OK
 * GetClrFore( GetClrPair( "W/N,GR+/R", 2 ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * GetClrBack(), GetClrPair(), SetColor()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'GetClrFore( "W+/B" )                      ', GetClrFore( "W+/B" ), "W+" )
   Check( 'GetClrFore( GetClrPair( "W/N,GR+/R", 2 ) ) ', GetClrFore( GetClrPair( "W/N,GR+/R", 2 ) ), "GR+" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
