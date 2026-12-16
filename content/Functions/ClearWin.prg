/*
 * $DOC$
 * $NAME$
 * ClearWin()
 *
 * $ONELINER$
 * Clear all or part of the screen
 *
 * $SYNTAX$
 * ClearWin( [nTop], [nLeft], [nBottom], [nRight], [xColor], [xChar] ) --> cNull
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the first corner of the area, from 0. By default the place
 * of the cursor.
 *
 * `nBottom`, `nRight`: the opposite corner. By default the last row and the
 * last column of the screen.
 *
 * `xColor`: the color, as a color string or a number. By default the color
 * of SetClearA().
 *
 * `xChar`: the character to fill with, as a string or a code. By default the
 * character of SetClearB().
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * ClearWin() fills an area with one character in one color. This makes the
 * background of a window or of the whole screen:
 * `ClearWin( 0, 0, MaxRow(), MaxCol(), "W/B" )`.
 *
 * $NOTES$
 * What goes beyond the screen is left out.
 *
 * ClearWin() needs a screen driver. Without one it raises an error.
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
 * ClearEol(), ClWin(), ColorWin(), Scroll()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   ClearWin( 2, 40, 8, 70, "W+/B", "." )

   Check( 'ScreenAttr( 5, 50 ) ', ScreenAttr( 5, 50 ), ColorToN( "W+/B" ) )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
