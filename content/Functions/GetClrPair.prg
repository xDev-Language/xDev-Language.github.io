/*
 * $DOC$
 * $NAME$
 * GetClrPair()
 *
 * $ONELINER$
 * Extract a color value from a color string
 *
 * $SYNTAX$
 * GetClrPair( cColorString, nPos ) --> cColorValue
 *
 * $ARGUMENTS$
 * `cColorString`: color values with commas between them, such as SetColor()
 * returns.
 *
 * `nPos`: the number of the color value, from 1.
 *
 * $RETURNS$
 * The color value. An empty string when there is no such value.
 *
 * $DESCRIPTION$
 * `GetClrPair( SetColor(), 2 )` is the current enhanced color. SetClrPair()
 * puts another color in its place.
 *
 * $NOTES$
 * ColorSelect() counts the same colors from 0.
 *
 * `cColorString` that is not a string or `nPos` that is not a number raises
 * an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * GetClrPair( cColors, 3 ) OK
 * GetClrPair( cColors, 5 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * GetClrBack(), GetClrFore(), SetClrPair(), SetColor()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cColors := "W/N,N/W,W+/B"

   Check( 'GetClrPair( cColors, 3 ) ', GetClrPair( cColors, 3 ), "W+/B" )
   Check( 'GetClrPair( cColors, 5 ) ', GetClrPair( cColors, 5 ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
