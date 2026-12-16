/*
 * $DOC$
 * $NAME$
 * ScreenAttr()
 *
 * $ONELINER$
 * Return the numeric color attribute for a specified coordinate on the screen
 *
 * $SYNTAX$
 * ScreenAttr( [nRow], [nCol] ) --> nAttribute
 *
 * $ARGUMENTS$
 * `nRow`: the row of the cell, from 0. Without it the row of the cursor.
 *
 * `nCol`: the column of the cell, from 0. Without it the column of the
 * cursor.
 *
 * $RETURNS$
 * The color of the cell as a number from 0 to 255, as ColorToN() gives
 * it. 0 for a cell outside the screen.
 *
 * $DESCRIPTION$
 * ScreenAttr() reads the color a cell of the screen has now. With
 * NToColor() the number becomes a color string again, and a program can
 * write in the color of a cell or test it.
 *
 * The foreground is `nAttribute % 16` and the background
 * `Int( nAttribute / 16 )`.
 *
 * $NOTES$
 * A cell written in the 24-bit colors of SetColorExt(), DispOutExt() or
 * DispOutAtExt() keeps the color of SetColor() that was current at that
 * moment, and ScreenAttr() returns this color, not the 24-bit one.
 *
 * ScreenAttr() needs a screen driver. Without one it raises an error.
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
 * ColorToN(), NToColor(), SetColor()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   DispOutAt( 2, 40, "xDev", "GR+/B" )

   Check( 'ScreenAttr( 2, 40 )                    ', ScreenAttr( 2, 40 ), ColorToN( "GR+/B" ) )
   Check( 'NToColor( ScreenAttr( 2, 40 ), .T. )   ', NToColor( ScreenAttr( 2, 40 ), .T. ), "GR+/B" )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
