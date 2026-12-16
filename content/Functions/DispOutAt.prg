/*
 * $DOC$
 * $NAME$
 * DispOutAt()
 *
 * $ONELINER$
 * Display a value on the screen at a row and a column
 *
 * $SYNTAX$
 * DispOutAt( nRow, nCol, exp, [cColor], [lSetPos] ) --> NIL
 *
 * $ARGUMENTS$
 * `nRow`: the row of the screen, from 0.
 *
 * `nCol`: the column of the screen, from 0.
 *
 * `exp`: the value to display: a string, a number, a date or a logical
 * value.
 *
 * `cColor`: the color string for this call. Without it the value has the
 * current color of SetColor().
 *
 * `lSetPos`: `.T.` leaves the cursor after the displayed value, `.F.`
 * leaves it where it was. Without it the setting of DispOutAtSetPos()
 * decides, which is `.T.` when the program starts.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DispOutAt() writes `exp` on the screen from `nRow`, `nCol`. A number
 * and a date are shown as `?` shows them. A logical value is shown as one
 * letter, `T` or `F`, the way Transform() shows it without a picture. `?`
 * shows `.T.` or `.F.` instead.
 *
 * `cColor` works for this call only: the colors of SetColor() are the
 * same after it as before.
 *
 * What goes beyond the right edge of the screen is not shown. The text
 * does not go on in the next row.
 *
 * DispOutAt() always writes to the screen, also after SET DEVICE TO
 * PRINTER.
 *
 * $NOTES$
 * DispOutAt() needs a screen driver. Without one it raises an error.
 *
 * `nRow` or `nCol` that is not a number from 0 to 65535 raises an
 * argument error. So does `exp` of another type, `cColor` that is not a
 * string and `lSetPos` that is not a logical value.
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
 * DispOut(), DispOutAtExt(), DispOutAtSetPos(), SetColor(), GtSetGlyph(), Transform()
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

   DispOutAt( 2, 10, "Name:" )
   DispOutAt( 2, 16, "Anna", "W+/B" )
   DispOutAt( 3, 10, 1250.5 )
   DispOutAt( 4, 10, Date() )
   DispOutAt( 5, 10, .T. )

   // .F.: the cursor stays in row 10
   SetPos( 10, 0 )
   DispOutAt( 7, 10, "The cursor is in row", NIL, .F. )
   DispOutAt( 7, 30, Row() )

   Inkey( 0 )

RETURN
