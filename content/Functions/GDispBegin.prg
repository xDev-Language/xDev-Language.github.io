/*
 * $DOC$
 * $NAME$
 * GDispBegin()
 *
 * $ONELINER$
 * Start a group of drawing in pixels that the window shows at GDispEnd()
 *
 * $SYNTAX$
 * GDispBegin() --> NIL
 *
 * $ARGUMENTS$
 * None. Arguments given to it are not looked at.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GDispBegin() opens a group of drawing with GWriteAt(), GPutPixel(),
 * GLine(), GRect(), GEllipse() and GFloodFill(). The matching GDispEnd()
 * closes it. A picture made of many parts then appears in one step and
 * does not flicker.
 *
 * In a driver that draws in pixels GDispBegin() does what DispBegin()
 * does: it adds 1 to the display counter that DispCount() returns. The
 * text output is held too, until the counter is back at 0. The driver also
 * counts the open GDispBegin() calls by itself.
 *
 * Calls can be nested. Each GDispBegin() needs its own GDispEnd(). Only
 * the GDispEnd() that brings the counter back to 0 shows the held
 * output.
 *
 * - GTGLFW and GTXWC draw into their picture of the window and show it
 *   when the counter is back at 0.
 * - GTSDL3 draws all drawing of the group on its drawing surface and shows
 *   it at the last GDispEnd().
 * - GTWVT asks the window to paint itself again after each drawing, also
 *   between GDispBegin() and GDispEnd().
 * - GTANSI does nothing. DispCount() does not change.
 *
 * $NOTES$
 * GDispBegin() and DispBegin() add to the same counter. GDispEnd() and
 * DispEnd() take from it. Pair GDispBegin() with GDispEnd()
 * and DispBegin() with DispEnd(). GTGLFW and GTXWC ignore a GDispEnd()
 * that has no open GDispBegin(). GTSDL3 and GTWVT then still take 1 from
 * the counter, and so close a DispBegin() of the program.
 *
 * A GDispBegin() without its GDispEnd() keeps the window held: later
 * drawing and text output are not shown.
 *
 * GDispBegin() needs a screen driver. Without one it raises error 1901.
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
 * GDispEnd(), DispBegin(), DispEnd(), DispCount(), GWriteAt(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lGraphic := GtIsGraphic()
   LOCAL nStep := IIF( lGraphic, 1, 0 )
   LOCAL nBefore := DispCount()
   LOCAL xResult, nOuter, nInner, nBack, nAfter, nY, nLine, nColor

   // the lines appear together, at the last GDispEnd()
   xResult := GDispBegin()
   nOuter := DispCount()
   GDispBegin()
   nInner := DispCount()

   IF lGraphic
      nY := GtGetScreenHeight() - 120
      FOR nLine := 0 TO 4
         nColor := GMakeColor( 255, 255 - nLine * 50, nLine * 50 )
         GWriteAt( nY + nLine * 20, 20, "Line " + LTrim( Str( nLine + 1 ) ) + " of a group drawn at once", nColor )
      NEXT
   ENDIF

   GDispEnd()
   nBack := DispCount()
   GDispEnd()
   nAfter := DispCount()

   s_Check( 'GDispBegin() gives NIL               ', xResult, NIL )
   s_Check( 'Outer GDispBegin()                   ', nOuter, nBefore + nStep )
   s_Check( 'Inner GDispBegin()                   ', nInner, nBefore + 2 * nStep )
   s_Check( 'Inner GDispEnd()                     ', nBack, nBefore + nStep )
   s_Check( 'All GDispBegin() calls are ended     ', nAfter, nBefore )
   s_Check( 'Arguments are not looked at          ', s_ErrorCode( {|| GDispBegin( "x" ), GDispEnd( "x" ) } ), 0 )
   s_Check( 'The counter is back                  ', DispCount(), nBefore )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
