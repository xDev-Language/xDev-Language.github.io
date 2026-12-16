/*
 * $DOC$
 * $NAME$
 * GtGetScreenHeight()
 *
 * $ONELINER$
 * Return the height of the drawing surface of the screen in pixels
 *
 * $SYNTAX$
 * GtGetScreenHeight() --> nHeight
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The height of the screen of the program in the pixels of the driver.
 * 0 in a text terminal.
 *
 * $DESCRIPTION$
 * The screen is the surface on which the driver draws the text and the
 * graphics of the program. GtGetScreenHeight() returns its height in the
 * pixels in which the program gives the positions of its graphics.
 *
 * It is not the height of the window on the desktop, which
 * GtGetWindowHeight() returns, nor the number of pixels the driver really
 * draws, which GtGetOutputHeight() returns, nor the height of the monitor,
 * which GtGetDesktopHeight() returns. On a scaled or high-DPI screen the
 * first three can differ.
 *
 * - GTWVT returns the number of rows times the height of a cell in
 *   logical pixels, the pixels of a display at 100% scale (96 per inch).
 *   On a scaled display this is less than GtGetWindowHeight().
 * - GTXWC returns the number of rows times the height of a cell, the
 *   same value as GtGetOutputHeight().
 * - GTGLFW returns the number of rows times 18, the height of its cell.
 * - GTSDL3 returns the logical height: GtGetOutputHeight() divided by the
 *   scale of the display, rounded, at least 1. It follows the size of the
 *   window, not the number of rows.
 * - GTANSI returns 0.
 *
 * $NOTES$
 * GtGetScreenHeight() only reads the height. An argument is ignored and
 * raises no error.
 *
 * GtGetScreenHeight() needs a screen driver. Without one it raises error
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
 * GtGetScreenWidth(), GtGetScreenDepth(), GtGetOutputHeight(), GtGetPixelDensity(), GtGetFontSize(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nHeight := GtGetScreenHeight()

   s_Check( 'Result is a number             ', ValType( nHeight ), "N" )
   s_Check( 'Result is not negative         ', nHeight >= 0, .T. )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: height > 0     ', nHeight > 0, .T. )
   ELSE
      s_Check( 'Text driver: height is 0       ', nHeight, 0 )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetScreenHeight( 1 ), nHeight )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetScreenHeight( "x" ) } ), 0 )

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
