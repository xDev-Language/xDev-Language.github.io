/*
 * $DOC$
 * $NAME$
 * InvertAttr()
 *
 * $ONELINER$
 * Exchange the foreground and background color
 *
 * $SYNTAX$
 * InvertAttr( xColor ) --> nInvertedAttribute
 *
 * $ARGUMENTS$
 * `xColor`: the color, as a color string or a number.
 *
 * $RETURNS$
 * The inverted color as a number from 0 to 255.
 *
 * $DESCRIPTION$
 * The foreground becomes the background and the background becomes the
 * foreground. `"W/N"` gives the number of `"N/W"`. Text in the inverted color
 * stands out.
 *
 * InvertWin() inverts an area of the screen.
 *
 * $NOTES$
 * The bright foreground stays bright: `"W+/B"` gives `"B+/W"`.
 *
 * NToColor() turns the number into a color string.
 *
 * `xColor` that is not a string or a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * InvertAttr( 7 )                       OK
 * NToColor( InvertAttr( "W+/B" ), .T. ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ColorToN(), InvertWin(), NToColor()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'InvertAttr( 7 )                       ', InvertAttr( 7 ), 112 )
   Check( 'NToColor( InvertAttr( "W+/B" ), .T. ) ', NToColor( InvertAttr( "W+/B" ), .T. ), "B+/W" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
