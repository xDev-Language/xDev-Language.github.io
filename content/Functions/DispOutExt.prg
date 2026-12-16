/*
 * $DOC$
 * $NAME$
 * DispOutExt()
 *
 * $ONELINER$
 * Display a value at the cursor in 24-bit colors
 *
 * $SYNTAX$
 * DispOutExt( exp, nForeground, nBackground ) --> NIL
 *
 * $ARGUMENTS$
 * `exp`: the value to display: a string, a number, a date or a logical
 * value.
 *
 * `nForeground`: the color of the text as `0xRRGGBB`, from 0 to
 * 0xFFFFFF.
 *
 * `nBackground`: the color behind the text as `0xRRGGBB`, from 0 to
 * 0xFFFFFF.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DispOutExt() works as DispOut(), but writes `exp` in two colors of 24
 * bits in place of a color string. The cursor stays after the value.
 *
 * The colors work for this call only: the colors of SetColor() and of
 * SetColorExt() are the same after it as before.
 *
 * What goes beyond the right edge of the screen is not shown.
 *
 * $NOTES$
 * DispOutExt() needs a screen driver that shows 24-bit colors: GTWVT,
 * GTXWC, GTSDL3, GTGLFW, and GTANSI when its output is a terminal.
 * Without one it raises an error.
 *
 * `exp` of another type, and a color that is missing or is not a number
 * from 0 to 0xFFFFFF, raise an argument error.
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
 * DispOut(), DispOutAtExt(), SetColorExt()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   Scroll()
   SetPos( 2, 10 )

   DispOut( "Status: " )
   DispOutExt( " OK ", 0xFFFFFF, 0x2E8B57 )
   DispOut( "  " )
   DispOutExt( " Late ", 0x202020, 0xFFC864 )

   Inkey( 0 )

RETURN
