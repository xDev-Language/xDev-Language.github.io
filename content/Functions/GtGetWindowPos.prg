/*
 * $DOC$
 * $NAME$
 * GtGetWindowPos()
 *
 * $ONELINER$
 * Get the position of the window on the desktop in pixels
 *
 * $SYNTAX$
 * GtGetWindowPos( @nX, @nY ) --> NIL
 *
 * $ARGUMENTS$
 * `@nX`: a variable passed by reference. It receives the distance of the
 * window from the left edge of the desktop in pixels.
 *
 * `@nY`: a variable passed by reference. It receives the distance of the
 * window from the top edge of the desktop in pixels.
 *
 * $RETURNS$
 * NIL. The position comes in `nX` and `nY`.
 *
 * $DESCRIPTION$
 * GtGetWindowPos() reads where the window is now, also after the user has
 * moved it. The numbers are whole pixels of the desktop and can be
 * negative when the window is partly off the screen or on a monitor to
 * the left of or above the main one.
 *
 * The point the drivers give is not the same:
 *
 * - GTWVT gives the top left corner of the frame of the window.
 * - GTXWC gives the top left corner of the frame when the window manager
 *   tells the size of the frame, otherwise the corner of the inside of
 *   the window.
 * - GTSDL3 and GTGLFW give the top left corner of the inside of the
 *   window, under the title bar.
 * - GTANSI has no window of its own and gives 0 and 0.
 *
 * GTWVT opens its window only when the program shows something or waits
 * for a key. Before that GtGetWindowPos() gives 0 and 0.
 *
 * $NOTES$
 * An argument that is not passed by reference keeps its value. No error
 * is raised.
 *
 * GtGetWindowPos() needs a screen driver. Without one it raises an error.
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
 * GtSetWindowPos(), GtGetWindowWidth(), GtGetWindowHeight(), GtIsGraphic()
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
   LOCAL nOther := -1

   ? "GtGetWindowPos() example"
   Inkey( 0.1 )   // let a window that opens late appear first

   s_Check( 'GtGetWindowPos( @nX, @nY ) is NIL   ', GtGetWindowPos( @nX, @nY ), NIL )
   s_Check( 'nX is a number                      ', ValType( nX ), "N" )
   s_Check( 'nY is a number                      ', ValType( nY ), "N" )

   ? "The window is at", nX, nY

   IF ! GtIsGraphic()
      s_Check( 'Text terminal gives 0 and 0         ', nX == 0 .AND. nY == 0, .T. )
   ENDIF

   GtGetWindowPos( nOther, nOther )
   s_Check( 'Without @ the variable keeps -1     ', nOther, -1 )

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
