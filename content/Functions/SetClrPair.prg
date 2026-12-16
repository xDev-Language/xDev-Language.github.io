/*
 * $DOC$
 * $NAME$
 * SetClrPair()
 *
 * $ONELINER$
 * Replace a color value in a color string
 *
 * $SYNTAX$
 * SetClrPair( cColorString, nPos, cColor ) --> cNewColorString
 *
 * $ARGUMENTS$
 * `cColorString`: color values with commas between them, such as SetColor()
 * returns.
 *
 * `nPos`: the number of the color value to replace, from 1.
 *
 * `cColor`: the new color value.
 *
 * $RETURNS$
 * The new color string. An empty string when there is no value at `nPos`.
 *
 * $DESCRIPTION$
 * SetClrPair() changes one color and leaves the others. To change only the
 * enhanced color write
 * `SetColor( SetClrPair( SetColor(), 2, "GR+/B" ) )`.
 *
 * $NOTES$
 * `cColor` is not checked, so a wrong color goes into the string too.
 *
 * `cColorString` or `cColor` that is not a string, or `nPos` that is not a
 * number, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * GetClrPair( cColor, 6 )           OK
 * SetClrPair( "W/N,N/W", 2, "GR+/B" ) OK
 * SetClrPair( "W/N", 3, "R/W" )       OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * GetClrPair(), GetPairPos(), SetColor()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cColor := "W/R,W/G,W/B,W+/R,W+/G,W+/B,W/BG,W+/BG"

   cColor := SetClrPair( cColor, 6, "BG+/R" )

   Check( 'GetClrPair( cColor, 6 )           ', GetClrPair( cColor, 6 ), "BG+/R" )
   Check( 'SetClrPair( "W/N,N/W", 2, "GR+/B" ) ', SetClrPair( "W/N,N/W", 2, "GR+/B" ), "W/N,GR+/B" )
   Check( 'SetClrPair( "W/N", 3, "R/W" )       ', SetClrPair( "W/N", 3, "R/W" ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
