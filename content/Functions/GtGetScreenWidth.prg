/*
 * $DOC$
 * $NAME$
 * GtGetScreenWidth()
 *
 * $ONELINER$
 * Return the width of the drawing surface of the screen in pixels
 *
 * $SYNTAX$
 * GtGetScreenWidth() --> nWidth
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The width of the screen of the program in the pixels of the driver.
 * 0 in a text terminal.
 *
 * $DESCRIPTION$
 * The screen is the surface on which the driver draws the text and the
 * graphics of the program. GtGetScreenWidth() returns its width in the
 * pixels in which the program gives the positions of its graphics.
 *
 * It is not the width of the window on the desktop, which
 * GtGetWindowWidth() returns, nor the number of pixels the driver really
 * draws, which GtGetOutputWidth() returns, nor the width of the monitor,
 * which GtGetDesktopWidth() returns. On a scaled or high-DPI screen the
 * first three can differ.
 *
 * - GTWVT returns the number of columns times the width of a cell in
 *   logical pixels, the pixels of a display at 100% scale (96 per inch).
 *   On a scaled display this is less than GtGetWindowWidth().
 * - GTXWC returns the number of columns times the width of a cell, the
 *   same value as GtGetOutputWidth().
 * - GTGLFW returns the number of columns times 9, the width of its cell.
 * - GTSDL3 returns the logical width: GtGetOutputWidth() divided by the
 *   scale of the display, rounded, at least 1. It follows the size of the
 *   window, not the number of columns.
 * - GTANSI returns 0.
 *
 * $NOTES$
 * GtGetScreenWidth() only reads the width. An argument is ignored and
 * raises no error.
 *
 * GtGetScreenWidth() needs a screen driver. Without one it raises error
 * 1901.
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
 * GtGetScreenHeight(), GtGetScreenDepth(), GtGetOutputWidth(), GtGetPixelDensity(), GtGetFontWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nWidth := GtGetScreenWidth()

   s_Check( 'Result is a number             ', ValType( nWidth ), "N" )
   s_Check( 'Result is not negative         ', nWidth >= 0, .T. )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: width > 0      ', nWidth > 0, .T. )
   ELSE
      s_Check( 'Text driver: width is 0        ', nWidth, 0 )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetScreenWidth( 1 ), nWidth )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetScreenWidth( "x" ) } ), 0 )

   // Wait for a key so that a graphic window stays open
   Inkey( 0 )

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
