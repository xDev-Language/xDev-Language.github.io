/*
 * $DOC$
 * $NAME$
 * GtGetLogicalWidth()
 *
 * $ONELINER$
 * Return the width of the screen in logical pixels
 *
 * $SYNTAX$
 * GtGetLogicalWidth() --> nWidth
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The width of the screen of the program in logical pixels, an integer.
 * 0 in a text terminal.
 *
 * $DESCRIPTION$
 * Logical pixels are the pixels in which the program gives the positions
 * of its graphics. On a scaled or high-DPI display one logical pixel can
 * cover more than one pixel of the monitor. GtGetLogicalWidth() returns
 * the width of the screen in these units. In every driver it is the same
 * value as GtGetScreenWidth().
 *
 * The other width functions measure something else:
 *
 * - GtGetWindowWidth() returns the width of the inside of the window, in
 *   the units the system uses for windows.
 * - GtGetOutputWidth() returns the number of pixels the driver really
 *   draws.
 * - GtGetDesktopWidth() returns the width of the monitor.
 * - GtGetViewportWidth() returns the number of columns, not pixels.
 *
 * Drivers:
 *
 * - GTWVT returns the number of columns times the width of a cell in
 *   logical pixels of 1/96 inch. The width of a cell in the pixels of the
 *   monitor is converted with the DPI of the window and rounded, at least
 *   1. On a scaled display this is less than GtGetWindowWidth().
 * - GTXWC returns the number of columns times the width of a cell, the
 *   same value as GtGetOutputWidth().
 * - GTGLFW returns the number of columns times 9, the width of its cell.
 *   It does not follow the size of the window.
 * - GTSDL3 returns GtGetOutputWidth() divided by the scale of the
 *   display, rounded, at least 1, as it was at the last drawing, resize or
 *   change of scale of the window. It follows the size of the window, not
 *   the number of columns.
 * - GTANSI returns 0.
 *
 * $NOTES$
 * GtGetLogicalWidth() only reads the width. An argument is ignored and
 * raises no error.
 *
 * GtGetLogicalWidth() needs a screen driver. Without one it raises error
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
 * GtGetLogicalHeight(), GtGetScreenWidth(), GtGetWindowWidth(), GtGetOutputWidth(), GtGetDesktopWidth(), GtGetViewportWidth(), GtGetDisplayScale(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nWidth := GtGetLogicalWidth()

   s_Check( 'Result is a number             ', ValType( nWidth ), "N" )
   s_Check( 'Result is not negative         ', nWidth >= 0, .T. )
   s_Check( 'Same as GtGetScreenWidth()     ', nWidth, GtGetScreenWidth() )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: width > 0      ', nWidth > 0, .T. )
   ELSE
      s_Check( 'Text driver: width is 0        ', nWidth, 0 )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetLogicalWidth( 1 ), nWidth )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetLogicalWidth( "x" ) } ), 0 )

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
