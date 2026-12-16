/*
 * $DOC$
 * $NAME$
 * ColorWin()
 *
 * $ONELINER$
 * Replace a color attribute in a screen area
 *
 * $SYNTAX$
 * ColorWin( [nTop], [nLeft], [nBottom], [nRight], [xNewColor], [xOldColor] ) --> cNull
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the first corner of the area, from 0. By default the place
 * of the cursor.
 *
 * `nBottom`, `nRight`: the opposite corner. By default the last row and the
 * last column of the screen.
 *
 * `xNewColor`: the new color, as a color string or a number. By default the
 * color of SetClearA().
 *
 * `xOldColor`: only cells of this color change. Without it all cells of the
 * area change.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * ColorWin() changes the color and leaves the text. It can mark the current
 * row of a list or show a window as not active.
 *
 * $NOTES$
 * What goes beyond the screen is left out.
 *
 * ColorWin() needs a screen driver. Without one it raises an error.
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
 * ClearWin(), ColorToN(), InvertWin(), ScreenAttr()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   ClearWin( 2, 40, 8, 70, "W+/B", " " )
   ClearWin( 4, 45, 6, 65, "W/R", " " )

   ColorWin( 2, 40, 8, 70, "N/W", "W+/B" )

   Check( 'ScreenAttr( 2, 40 ) ', ScreenAttr( 2, 40 ), ColorToN( "N/W" ) )
   Check( 'ScreenAttr( 5, 50 ) ', ScreenAttr( 5, 50 ), ColorToN( "W/R" ) )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
