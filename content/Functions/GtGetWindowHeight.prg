/*
 * $DOC$
 * $NAME$
 * GtGetWindowHeight()
 *
 * $ONELINER$
 * Get the height of the inside of the window in pixels
 *
 * $SYNTAX$
 * GtGetWindowHeight() --> nHeight
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The height of the inside of the window in pixels, without the frame and
 * the title bar. 0 when the driver has no window of its own.
 *
 * $DESCRIPTION$
 * GtGetWindowHeight() returns how high the area is in which the driver
 * draws the screen. It follows the window when the user or the program
 * changes its size. The height cannot be set with this function.
 *
 * - GTWVT and GTXWC read the height of the window at the call. Before
 *   GTWVT opens its window it returns the height of all rows, the number
 *   of rows times the height of a cell.
 * - GTGLFW reads the height at the call. GTSDL3 returns the height it got
 *   with the last change of the window. Both give it in the units the
 *   system uses for windows, which on a display with scaling can differ
 *   from the pixels of the picture.
 * - GTANSI returns 0.
 *
 * $NOTES$
 * The height is often the number of rows times GtGetFontSize(), but it
 * can be larger, for example in a maximized window.
 *
 * GtGetWindowHeight() needs a screen driver. Without one it raises an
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
 * GtGetWindowWidth(), GtGetWindowPos(), GtGetFontSize(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nHeight

   ? "GtGetWindowHeight() example"
   Inkey( 0.1 )   // let a window that opens late appear first

   nHeight := GtGetWindowHeight()

   s_Check( 'GtGetWindowHeight() is a number     ', ValType( nHeight ), "N" )

   IF GtIsGraphic()
      s_Check( 'Window driver: height above 0       ', nHeight > 0, .T. )
      ? "The window is", nHeight, "pixels high."
      ? "The rows take", ( MaxRow() + 1 ) * GtGetFontSize(), "pixels."
   ELSE
      s_Check( 'Text terminal: height 0             ', nHeight, 0 )
   ENDIF

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
