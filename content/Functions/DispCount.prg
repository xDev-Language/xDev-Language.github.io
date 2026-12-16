/*
 * $DOC$
 * $NAME$
 * DispCount()
 *
 * $ONELINER$
 * Return the number of DispBegin() calls not yet ended by DispEnd()
 *
 * $SYNTAX$
 * DispCount() --> nCount
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The display counter. 0 when the screen is not held.
 *
 * $DESCRIPTION$
 * Each DispBegin() adds 1 to the display counter and each DispEnd()
 * takes 1 from it. The counter never goes below 0. While it is above 0
 * the screen does not show the output.
 *
 * With DispCount() a function can see whether the screen is held, or end
 * all levels at once with a loop of DispEnd() while DispCount() is above
 * 0.
 *
 * All windows of WOpen() share one counter, the counter of the real
 * screen. DispCount() returns the same number in every window.
 *
 * $NOTES$
 * DispCount() needs a screen driver. Without one it raises error 1901.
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
 * DispBegin(), DispEnd(), WOpen(), WSelect()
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
   LOCAL nStart, nThree, nEnded, nWindow, nInWindow, nOnScreen

   Scroll()
   nStart := DispCount()

   // Three levels
   DispBegin()
   DispBegin()
   DispBegin()
   nThree := DispCount()

   // End all levels
   DO WHILE DispCount() > 0
      DispEnd()
   ENDDO
   nEnded := DispCount()

   // The counter of a window is the counter of the screen
   nWindow := WOpen( 5, 10, 10, 50, .T. )
   DispBegin()
   nInWindow := DispCount()
   WSelect( 0 )
   nOnScreen := DispCount()
   WSelect( nWindow )
   DispEnd()
   WClose()

   SetPos( 0, 0 )

   s_Check( 'DispCount() at the start             ', nStart, 0 )
   s_Check( 'After three DispBegin() calls        ', nThree, 3 )
   s_Check( 'After the loop of DispEnd()          ', nEnded, 0 )
   s_Check( 'DispBegin() in a window              ', nInWindow, 1 )
   s_Check( 'The same counter in window 0         ', nOnScreen, 1 )
   s_Check( 'DispCount() at the end               ', DispCount(), 0 )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

   RestScreen( 0, 0, MaxRow(), MaxCol(), cScreen )
   SetPos( nCursorRow, nCursorCol )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
