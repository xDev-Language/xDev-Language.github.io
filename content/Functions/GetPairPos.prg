/*
 * $DOC$
 * $NAME$
 * GetPairPos()
 *
 * $ONELINER$
 * Return the absolute position of a color value in a color string
 *
 * $SYNTAX$
 * GetPairPos( cColorString, nPos ) --> nAbsPos
 *
 * $ARGUMENTS$
 * `cColorString`: color values with commas between them, such as SetColor()
 * returns.
 *
 * `nPos`: the number of the color value, from 1.
 *
 * $RETURNS$
 * The position in the string where the color value begins. 0 when there is no
 * such value.
 *
 * $DESCRIPTION$
 * GetPairPos() gives the place of a color value and GetPairLen() its length.
 * With both of them SubStr() can take it out of the color string.
 *
 * GetClrPair() gives the color value at once.
 *
 * $NOTES$
 * `cColorString` that is not a string or `nPos` that is not a number raises
 * an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * GetPairPos( cColors, 2 ) OK
 * GetPairPos( cColors, 3 ) OK
 * GetPairPos( cColors, 4 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * GetClrPair(), GetPairLen(), SetClrPair()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cColors := "W/N,N/W,W+/B"

   Check( 'GetPairPos( cColors, 2 ) ', GetPairPos( cColors, 2 ), 5 )
   Check( 'GetPairPos( cColors, 3 ) ', GetPairPos( cColors, 3 ), 9 )
   Check( 'GetPairPos( cColors, 4 ) ', GetPairPos( cColors, 4 ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
