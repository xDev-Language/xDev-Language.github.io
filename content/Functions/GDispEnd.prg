/*
 * $DOC$
 * $NAME$
 * GDispEnd()
 *
 * $ONELINER$
 * Show the drawing in pixels held since GDispBegin()
 *
 * $SYNTAX$
 * GDispEnd() --> NIL
 *
 * $ARGUMENTS$
 * None. Arguments given to it are not looked at.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GDispEnd() closes the group of drawing that GDispBegin() opened. In a
 * driver that draws in pixels it does what DispEnd() does: it takes 1 from
 * the display counter that DispCount() returns. The GDispEnd() that brings
 * the counter back to 0 shows the held drawing and text output at once.
 *
 * - GTGLFW and GTXWC take 1 from the counter only when a GDispBegin() is
 *   open. A GDispEnd() without one does nothing.
 * - GTSDL3 shows the drawing of the group when the last open GDispBegin()
 *   is closed.
 * - GTSDL3 and GTWVT take 1 from the counter also when no GDispBegin() is
 *   open. The counter does not go below 0.
 * - GTANSI does nothing. DispCount() does not change.
 *
 * $NOTES$
 * GDispEnd() and DispEnd() take from the same counter. A GDispEnd() that
 * has no GDispBegin() can close a DispBegin() of the program in GTSDL3 and
 * GTWVT. Pair GDispBegin() with GDispEnd() and DispBegin() with DispEnd().
 *
 * GDispEnd() needs a screen driver. Without one it raises error 1901.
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
 * GDispBegin(), DispEnd(), DispBegin(), DispCount(), GWriteAt(), GtIsGraphic()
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
   LOCAL xResult, nHeld, nAfter, nY

   GDispBegin()
   nHeld := DispCount()

   IF lGraphic
      // drawn now, shown at GDispEnd()
      nY := GtGetScreenHeight() - 60
      GWriteAt( nY, 20, "Shown at GDispEnd()", GMakeColor( 0, 255, 128 ) )
      GWriteAt( nY + 20, 20, "together with this line", GMakeColor( 0, 192, 255 ) )
   ENDIF

   xResult := GDispEnd()
   nAfter := DispCount()

   s_Check( 'GDispBegin() holds the window        ', nHeld, nBefore + nStep )
   s_Check( 'GDispEnd() gives NIL                 ', xResult, NIL )
   s_Check( 'GDispEnd() ends the group            ', nAfter, nBefore )

   s_Check( 'Arguments are not looked at          ', s_ErrorCode( {|| GDispBegin( "x" ), GDispEnd( 1, 2 ) } ), 0 )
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
