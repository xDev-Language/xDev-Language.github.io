/*
 * $DOC$
 * $NAME$
 * GtGetWindowWidth()
 *
 * $ONELINER$
 * Get the width of the inside of the window in pixels
 *
 * $SYNTAX$
 * GtGetWindowWidth() --> nWidth
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The width of the inside of the window in pixels, without the frame.
 * 0 when the driver has no window of its own.
 *
 * $DESCRIPTION$
 * GtGetWindowWidth() returns how wide the area is in which the driver
 * draws the screen. It follows the window when the user or the program
 * changes its size. The width cannot be set with this function.
 *
 * - GTWVT and GTXWC read the width of the window at the call. Before
 *   GTWVT opens its window it returns the width of all columns, the
 *   number of columns times the width of a cell.
 * - GTGLFW reads the width at the call. GTSDL3 returns the width it got
 *   with the last change of the window. Both give it in the units the
 *   system uses for windows, which on a display with scaling can differ
 *   from the pixels of the picture.
 * - GTANSI returns 0.
 *
 * $NOTES$
 * The width is often the number of columns times GtGetFontWidth(), but
 * it can be larger, for example in a maximized window.
 *
 * GtGetWindowWidth() needs a screen driver. Without one it raises an
 * error. Arguments are ignored.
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
 * GtGetWindowHeight(), GtGetWindowPos(), GtGetFontWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nWidth

   ? "GtGetWindowWidth() example"
   Inkey( 0.1 )   // let a window that opens late appear first

   nWidth := GtGetWindowWidth()

   s_Check( 'GtGetWindowWidth() is a number      ', ValType( nWidth ), "N" )

   IF GtIsGraphic()
      s_Check( 'Window driver: width above 0        ', nWidth > 0, .T. )
      ? "The window is", nWidth, "pixels wide."
      ? "The columns take", ( MaxCol() + 1 ) * GtGetFontWidth(), "pixels."
   ELSE
      s_Check( 'Text terminal: width 0              ', nWidth, 0 )
   ENDIF

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
