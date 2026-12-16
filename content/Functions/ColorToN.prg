/*
 * $DOC$
 * $NAME$
 * ColorToN()
 *
 * $ONELINER$
 * Convert a color string to a numeric color attribute
 *
 * $SYNTAX$
 * ColorToN( cColor ) --> nColorAttribute
 *
 * $ARGUMENTS$
 * `cColor`: a color as SetColor() writes it, for example `"W+/B"`. Of a
 * color string with commas only the first color is taken.
 *
 * $RETURNS$
 * The color as a number from 0 to 255. 0 for a string that is not a
 * color.
 *
 * $DESCRIPTION$
 * ColorToN() turns the letters of a color into the number the screen
 * keeps in each cell. The bits of the number are:
 *
 * | Bits | Value | Part |
 * |---|---|---|
 * | 0 to 2 | 0 to 7 | the foreground: `N`, `B`, `G`, `BG`, `R`, `RB`, `GR`, `W` |
 * | 3 | 8 | `+`: the bright foreground |
 * | 4 to 6 | 16 to 112 | the background, the same colors times 16 |
 * | 7 | 128 | `*`: the bright or blinking background |
 *
 * So `"W+/B"` is 7 + 8 + 16 = 31. The foreground is `nColor % 16` and the
 * background `Int( nColor / 16 )`.
 *
 * Numbers from 0 to 15 can stand in place of the letters, as in SetColor():
 * `"15/1"` is also 31.
 *
 * ColorToN() is the reverse of NToColor().
 *
 * $NOTES$
 * ColorToN() needs no screen driver.
 *
 * `cColor` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ColorToN( "W/N" )  OK
 * ColorToN( "W+/B" ) OK
 * ColorToN( "N/W" )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * NToColor(), SetColor()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'ColorToN( "W/N" )  ', ColorToN( "W/N" ), 7 )
   Check( 'ColorToN( "W+/B" ) ', ColorToN( "W+/B" ), 31 )
   Check( 'ColorToN( "N/W" )  ', ColorToN( "N/W" ), 112 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
