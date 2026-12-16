/*
 * $DOC$
 * $NAME$
 * GtSetWindowPos()
 *
 * $ONELINER$
 * Move the window to a position on the desktop in pixels
 *
 * $SYNTAX$
 * GtSetWindowPos( nX, nY ) --> NIL
 *
 * $ARGUMENTS$
 * `nX`: the distance of the window from the left edge of the desktop in
 * pixels.
 *
 * `nY`: the distance of the window from the top edge of the desktop in
 * pixels.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetWindowPos() moves the window and keeps its size. Negative numbers
 * move it to the left of or above the main monitor.
 *
 * GTWVT, GTSDL3 and GTGLFW place the same corner that GtGetWindowPos()
 * reads, so a position read by GtGetWindowPos() puts the window back
 * where it was.
 *
 * - GTWVT moves the corner of the frame. GTWVT opens its window only when
 *   the program shows something or waits for a key. A position set before
 *   is kept and the window opens there, when `nX` and `nY` are not
 *   negative.
 * - GTXWC asks the window manager of the desktop to move the window. The
 *   window manager decides which corner goes to `nX` and `nY`. GTXWC
 *   ignores a position below -32768 or above 32767.
 * - GTSDL3 and GTGLFW move the corner of the inside of the window. GTSDL3
 *   waits until the window has moved.
 * - GTANSI has no window of its own and does nothing.
 *
 * $NOTES$
 * The system decides where the window really goes. It can keep the window
 * on the screen or move it later, so GtGetWindowPos() just after the call
 * can give other numbers.
 *
 * GtSetWindowPos() needs a screen driver. Without one it raises an error.
 * `nX` or `nY` that is missing or not a number raises argument error 1102
 * and the window stays.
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
 * GtGetWindowPos(), GtGetWindowWidth(), GtGetWindowHeight(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nX
   LOCAL nY
   LOCAL nNewX
   LOCAL nNewY

   ? "GtSetWindowPos() example"
   Inkey( 0.1 )   // let a window that opens late appear first

   GtGetWindowPos( @nX, @nY )
   ? "The window is at", nX, nY

   s_Check( 'GtSetWindowPos() returns NIL        ', GtSetWindowPos( nX + 60, nY + 40 ), NIL )

   GtGetWindowPos( @nNewX, @nNewY )
   ? "After the move it is at", nNewX, nNewY

   IF ! GtIsGraphic()
      s_Check( 'Text terminal stays at 0 and 0      ', nNewX == 0 .AND. nNewY == 0, .T. )
   ENDIF

   s_Check( 'GtSetWindowPos( "1", 2 ): error     ', s_ErrorCode( {|| GtSetWindowPos( "1", 2 ) } ), 1102 )
   s_Check( 'GtSetWindowPos( 1 ): error          ', s_ErrorCode( {|| GtSetWindowPos( 1 ) } ), 1102 )
   s_Check( 'GtSetWindowPos(): error             ', s_ErrorCode( {|| GtSetWindowPos() } ), 1102 )

   ? "Press a key to move the window back."
   Inkey( 0 )

   // restore the position the window had
   GtSetWindowPos( nX, nY )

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
