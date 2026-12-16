/*
 * $DOC$
 * $NAME$
 * DispBegin()
 *
 * $ONELINER$
 * Hold the screen output until the matching DispEnd()
 *
 * $SYNTAX$
 * DispBegin() --> NIL
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DispBegin() adds 1 to the display counter. While the counter is above
 * 0, the output functions still write to the screen buffer, but the
 * screen does not show the changes. DispEnd() takes 1 from the counter.
 * The DispEnd() that brings it back to 0 shows all held changes at once.
 *
 * Calls can be nested. Each DispBegin() needs its own DispEnd(). Only the
 * last DispEnd() shows the screen. DispCount() returns the counter.
 *
 * The held output is already in the screen buffer: SaveScreen() and
 * ScreenAttr() return the new cells before DispEnd().
 *
 * Put DispBegin() and DispEnd() around output that draws many cells, for
 * example a box with its text. The screen then changes in one step and
 * does not flicker.
 *
 * All windows of WOpen() share one counter, the counter of the real
 * screen. DispBegin() in a window holds the output of all windows.
 *
 * $NOTES$
 * DispBegin() needs a screen driver. Without one it raises error 1901.
 *
 * A DispBegin() without its DispEnd() keeps the screen held: later output
 * stays in the buffer and is not shown.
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
 * DispEnd(), DispCount(), DispBox(), DispOutAt(), SaveScreen(), RestScreen()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cScreen := SaveScreen()
   LOCAL nCursorRow := Row()
   LOCAL nCursorCol := Col()
   LOCAL nRow, nHeld, nShown, lBuffer
   LOCAL nOuter, nInner, nBack, xResult

   Scroll()

   // The ten rows appear together, after DispEnd()
   DispBegin()
   nHeld := DispCount()
   FOR nRow := 2 TO 11
      DispOutAt( nRow, 4, "Row " + Str( nRow, 2 ) + " was drawn while the screen was held" )
   NEXT

   // The screen buffer has the new text before DispEnd()
   lBuffer := BAsc( SaveScreen( 2, 4, 2, 4 ) ) == Asc( "R" )
   DispEnd()
   nShown := DispCount()

   // Nested calls: only the last DispEnd() shows the screen
   DispBegin()
   nOuter := DispCount()
   DispBegin()
   nInner := DispCount()
   DispEnd()
   nBack := DispCount()
   DispEnd()

   xResult := DispBegin()
   DispEnd()

   Inkey( 2 )
   Scroll()
   SetPos( 0, 0 )

   s_Check( 'DispCount() after DispBegin()        ', nHeld, 1 )
   s_Check( 'The buffer has the held text         ', lBuffer, .T. )
   s_Check( 'DispCount() after DispEnd()          ', nShown, 0 )
   s_Check( 'Outer DispBegin()                    ', nOuter, 1 )
   s_Check( 'Inner DispBegin()                    ', nInner, 2 )
   s_Check( 'Inner DispEnd()                      ', nBack, 1 )
   s_Check( 'DispBegin() gives NIL                ', xResult, NIL )
   s_Check( 'All DispBegin() calls are ended      ', DispCount(), 0 )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

   RestScreen( 0, 0, MaxRow(), MaxCol(), cScreen )
   SetPos( nCursorRow, nCursorCol )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
