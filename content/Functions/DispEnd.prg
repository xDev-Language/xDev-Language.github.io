/*
 * $DOC$
 * $NAME$
 * DispEnd()
 *
 * $ONELINER$
 * Show the screen output held since DispBegin()
 *
 * $SYNTAX$
 * DispEnd() --> NIL
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DispEnd() takes 1 from the display counter of DispBegin(). When the
 * counter is then 0, the screen shows all changes held since the first
 * DispBegin(). While the counter is still above 0, DispEnd() shows
 * nothing.
 *
 * The counter never goes below 0. A DispEnd() without a DispBegin()
 * before it leaves the counter at 0 and shows the screen as it is.
 *
 * With WOpen() windows, DispEnd() first puts the output of all windows
 * together on the real screen and then takes 1 from the counter, which
 * all windows share.
 *
 * $NOTES$
 * DispEnd() needs a screen driver. Without one it raises error 1901.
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
 * DispBegin(), DispCount(), DispBox(), DispOutAt(), SaveScreen(), RestScreen()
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
   LOCAL nInner, nOuter, nExtra, xResult

   Scroll()
   DispOutAt( 1, 4, "The box comes in 2 seconds, with the last DispEnd()" )

   // Two levels: the inner DispEnd() shows nothing
   DispBegin()
   DispBegin()
   DispBox( 3, 4, 8, 40, 2 )
   DispOutAt( 5, 8, "Drawn while the screen was held" )
   DispEnd()
   nInner := DispCount()
   Inkey( 2 )
   DispEnd()
   nOuter := DispCount()

   // One DispEnd() more than DispBegin(): the counter stays 0
   DispEnd()
   nExtra := DispCount()

   DispBegin()
   xResult := DispEnd()

   Inkey( 2 )
   Scroll()
   SetPos( 0, 0 )

   s_Check( 'After the inner DispEnd()            ', nInner, 1 )
   s_Check( 'After the outer DispEnd()            ', nOuter, 0 )
   s_Check( 'DispEnd() at 0 keeps 0               ', nExtra, 0 )
   s_Check( 'DispEnd() gives NIL                  ', xResult, NIL )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

   RestScreen( 0, 0, MaxRow(), MaxCol(), cScreen )
   SetPos( nCursorRow, nCursorCol )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
