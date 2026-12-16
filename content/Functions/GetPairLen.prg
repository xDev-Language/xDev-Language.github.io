/*
 * $DOC$
 * $NAME$
 * GetPairLen()
 *
 * $ONELINER$
 * Return the length of a color value within a color string
 *
 * $SYNTAX$
 * GetPairLen( cColorString, nPos ) --> nLength
 *
 * $ARGUMENTS$
 * `cColorString`: color values with commas between them, such as SetColor()
 * returns.
 *
 * `nPos`: the number of the color value, from 1.
 *
 * $RETURNS$
 * The length of the color value. 0 when there is no such value.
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
 * GetPairLen( cColors, 1 ) OK
 * GetPairLen( cColors, 3 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * GetClrPair(), GetPairPos(), SetClrPair()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cColors := "W/N,N/W,W+/B"

   Check( 'GetPairLen( cColors, 1 ) ', GetPairLen( cColors, 1 ), 3 )
   Check( 'GetPairLen( cColors, 3 ) ', GetPairLen( cColors, 3 ), 4 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
