/*
 * $DOC$
 * $NAME$
 * InvertWin()
 *
 * $ONELINER$
 * Exchange the foreground and background color on the screen
 *
 * $SYNTAX$
 * InvertWin( [nTop], [nLeft], [nBottom], [nRight] ) --> cNull
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the first corner of the area, from 0. By default the place
 * of the cursor.
 *
 * `nBottom`, `nRight`: the opposite corner. By default the last row and the
 * last column of the screen.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * InvertWin() exchanges the foreground and the background of every cell in
 * the area. The text stays. This can mark a chosen row, and a second call
 * brings the first colors back.
 *
 * $NOTES$
 * The bright foreground stays bright: `"W+/B"` gives `"B+/W"`.
 *
 * What goes beyond the screen is left out.
 *
 * InvertWin() needs a screen driver. Without one it raises an error.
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
 * ColorWin(), InvertAttr(), ScreenAttr()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   ClearWin( 2, 40, 8, 70, "W/B", " " )
   DispOutAt( 5, 50, "xDev", "W/B" )

   InvertWin( 2, 40, 8, 70 )

   Check( 'ScreenAttr( 5, 50 ) ', ScreenAttr( 5, 50 ), ColorToN( "B/W" ) )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
