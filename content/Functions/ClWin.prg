/*
 * $DOC$
 * $NAME$
 * ClWin()
 *
 * $ONELINER$
 * Clear the characters and colors in a screen area
 *
 * $SYNTAX$
 * ClWin( [nTop], [nLeft], [nBottom], [nRight] ) --> cNull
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
 * ClWin() clears the area with the color of SetClearA() and the character of
 * SetClearB().
 *
 * ClearWin() does the same and takes the color and the character as
 * arguments.
 *
 * $NOTES$
 * What goes beyond the screen is left out.
 *
 * ClWin() needs a screen driver. Without one it raises an error.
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
 * ClearWin(), ClEol(), SetClearA(), SetClearB()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   SetClearA( "N/W" )
   SetClearB( "." )
   ClWin( 2, 40, 8, 70 )

   Check( 'ScreenAttr( 5, 50 ) ', ScreenAttr( 5, 50 ), ColorToN( "N/W" ) )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
