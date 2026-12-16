/*
 * $DOC$
 * $NAME$
 * SetColorExt()
 *
 * $ONELINER$
 * Return the current 24-bit colors and optionally set new ones
 *
 * $SYNTAX$
 * SetColorExt( [nForeground, nBackground] ) --> aPrevious
 *
 * $ARGUMENTS$
 * `nForeground`: the color of the text as `0xRRGGBB`, from 0 to
 * 0xFFFFFF.
 *
 * `nBackground`: the color behind the text as `0xRRGGBB`, from 0 to
 * 0xFFFFFF.
 *
 * Both colors are given together, or none of them.
 *
 * $RETURNS$
 * An array `{ nForeground, nBackground }` with the 24-bit colors from
 * before the call. Both elements are NIL when no 24-bit colors were set.
 *
 * $DESCRIPTION$
 * SetColor() takes its colors from a palette of 16 colors. SetColorExt()
 * gives the output any color: red, green and blue, each from 0 to 255,
 * in one number.
 *
 * From the call on, `?`, DispOut(), DispOutAt() and the other screen
 * functions write in these two colors, in place of the color of
 * SetColor(). The cells written before keep their colors.
 *
 * SetColor() with a color string ends the 24-bit colors and the output
 * uses the palette again. `SetColor( SetColor() )` does it without
 * changing the colors of SetColor().
 *
 * Without arguments SetColorExt() only returns the current colors.
 *
 * $NOTES$
 * In a driver that draws its own window the edge of the window outside
 * the cells has the background of SetColorExt() while it is set.
 *
 * SetColorExt() needs a screen driver that shows 24-bit colors: GTWVT,
 * GTXWC, GTSDL3, GTGLFW, and GTANSI when its output is a terminal.
 * Without one it raises an error.
 *
 * One argument, more than two, or a color that is not a number from 0 to
 * 0xFFFFFF raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * SetColor(), ColorSelect(), DispOutExt(), DispOutAtExt()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aOld

   SetColor( "W/N" )
   Scroll()

   ? "The color of SetColor()"

   aOld := SetColorExt( 0xFFFFFF, 0x2D5A88 )
   ? "White on a blue of 24 bits"
   ? "Before the call:", aOld[ 1 ], aOld[ 2 ]

   SetColorExt( 0x202020, 0xFFC864 )
   ? "Dark gray on orange"

   // the palette of SetColor() again
   SetColor( SetColor() )
   ? "The color of SetColor() again"

   Inkey( 0 )

RETURN
