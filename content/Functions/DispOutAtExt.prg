/*
 * $DOC$
 * $NAME$
 * DispOutAtExt()
 *
 * $ONELINER$
 * Display a value at a row and a column in 24-bit colors
 *
 * $SYNTAX$
 * DispOutAtExt( nRow, nCol, exp, nForeground, nBackground, [lSetPos] ) --> NIL
 *
 * $ARGUMENTS$
 * `nRow`: the row of the screen, from 0.
 *
 * `nCol`: the column of the screen, from 0.
 *
 * `exp`: the value to display: a string, a number, a date or a logical
 * value.
 *
 * `nForeground`: the color of the text as `0xRRGGBB`, from 0 to
 * 0xFFFFFF.
 *
 * `nBackground`: the color behind the text as `0xRRGGBB`, from 0 to
 * 0xFFFFFF.
 *
 * `lSetPos`: `.T.` leaves the cursor after the displayed value, `.F.`
 * leaves it where it was. Without it the setting of DispOutAtSetPos()
 * decides, which is `.T.` when the program starts.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DispOutAtExt() works as DispOutAt(), but writes `exp` in two colors of
 * 24 bits in place of a color string.
 *
 * The colors work for this call only: the colors of SetColor() and of
 * SetColorExt() are the same after it as before.
 *
 * What goes beyond the right edge of the screen is not shown. The text
 * does not go on in the next row.
 *
 * $NOTES$
 * DispOutAtExt() needs a screen driver that shows 24-bit colors: GTWVT,
 * GTXWC, GTSDL3, GTGLFW, and GTANSI when its output is a terminal.
 * Without one it raises an error.
 *
 * `nRow` or `nCol` that is not a number from 0 to 65535 raises an
 * argument error. So does `exp` of another type, a color that is missing
 * or is not a number from 0 to 0xFFFFFF, and `lSetPos` that is not a
 * logical value.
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
 * DispOutAt(), DispOutExt(), DispOutAtSetPos(), SetColorExt()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL n

   Scroll()

   DispOutAtExt( 1, 10, "A gradient of 24 bits:", 0xFFFFFF, 0x000000 )

   // one cell for each shade of blue
   FOR n := 0 TO 31
      DispOutAtExt( 3, 10 + n, " ", 0xFFFFFF, n * 8 )
   NEXT

   Inkey( 0 )

RETURN
