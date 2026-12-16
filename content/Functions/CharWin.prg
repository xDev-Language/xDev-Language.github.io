/*
 * $DOC$
 * $NAME$
 * CharWin()
 *
 * $ONELINER$
 * Replace characters in a screen area
 *
 * $SYNTAX$
 * CharWin( [nTop], [nLeft], [nBottom], [nRight], [xNewChar], [xOldChar] ) --> cNull
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the first corner of the area. By default the cursor.
 *
 * `nBottom`, `nRight`: the other corner. By default the end of the screen.
 *
 * `xNewChar`: the new character, as a string or a code. By default the one
 * set with SetClearB().
 *
 * `xOldChar`: the character to replace. Without it every character is
 * replaced.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * CharWin() changes characters on the screen and leaves the colors as they
 * are. With `xOldChar` it changes only that one, for example the dots of a
 * background around a text.
 *
 * ColorWin() changes the colors and leaves the characters.
 *
 * $NOTES$
 * Positions outside the screen are moved to its edge. The cursor does not
 * move.
 *
 * CharWin() needs a screen driver.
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
 * ClearWin(), ColorWin(), SetClearB()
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
   DispOutAt( 5, 50, "xDev", "W+/B" )

   CharWin( 2, 40, 8, 70, "*", "." )

   Check( 'ScreenAttr( 2, 40 ) ', ScreenAttr( 2, 40 ), ColorToN( "W+/B" ) )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
