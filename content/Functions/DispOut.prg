/*
 * $DOC$
 * $NAME$
 * DispOut()
 *
 * $ONELINER$
 * Display a value on the screen at the cursor
 *
 * $SYNTAX$
 * DispOut( exp, [cColor] ) --> NIL
 *
 * $ARGUMENTS$
 * `exp`: the value to display: a string, a number, a date or a logical
 * value.
 *
 * `cColor`: the color string for this call. Without it the value has the
 * current color of SetColor().
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DispOut() writes `exp` on the screen from the cursor and leaves the
 * cursor after the value. A number and a date are shown as `?` shows
 * them. A logical value is shown as one letter, `T` or `F`, the way
 * Transform() shows it without a picture. `?` shows `.T.` or `.F.`
 * instead.
 *
 * `cColor` works for this call only: the colors of SetColor() are the
 * same after it as before.
 *
 * What goes beyond the right edge of the screen is not shown. The text
 * does not go on in the next row and the screen does not scroll.
 *
 * DispOut() always writes to the screen, also after SET DEVICE TO
 * PRINTER.
 *
 * $NOTES$
 * DispOut() needs a screen driver. Without one it raises an error.
 *
 * `exp` of another type and `cColor` that is not a string raise an
 * argument error.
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
 * DispOutAt(), DispOutExt(), SetColor(), Transform()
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

   DispOut( "Total: " )
   DispOut( 1250.5, "W+/B" )
   DispOut( "  Paid: " )
   DispOut( .T. )

   Inkey( 0 )

RETURN
