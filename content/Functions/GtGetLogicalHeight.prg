/*
 * $DOC$
 * $NAME$
 * GtGetLogicalHeight()
 *
 * $ONELINER$
 * Return the height of the screen in logical pixels
 *
 * $SYNTAX$
 * GtGetLogicalHeight() --> nHeight
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The height of the screen of the program in logical pixels, an integer.
 * 0 in a text terminal.
 *
 * $DESCRIPTION$
 * Logical pixels are the pixels in which the program gives the positions
 * of its graphics. On a scaled or high-DPI display one logical pixel can
 * cover more than one pixel of the monitor. GtGetLogicalHeight() returns
 * the height of the screen in these units. In every driver it is the same
 * value as GtGetScreenHeight().
 *
 * The other height functions measure something else:
 *
 * - GtGetWindowHeight() returns the height of the inside of the window,
 *   in the units the system uses for windows.
 * - GtGetOutputHeight() returns the number of pixels the driver really
 *   draws.
 * - GtGetDesktopHeight() returns the height of the monitor.
 * - GtGetViewportHeight() returns the number of rows, not pixels.
 *
 * Drivers:
 *
 * - GTWVT returns the number of rows times the height of a cell in
 *   logical pixels of 1/96 inch. The height of a cell in the pixels of the
 *   monitor is converted with the DPI of the window and rounded, at least
 *   1. On a scaled display this is less than GtGetWindowHeight().
 * - GTXWC returns the number of rows times the height of a cell, the same
 *   value as GtGetOutputHeight().
 * - GTGLFW returns the number of rows times 18, the height of its cell.
 *   It does not follow the size of the window.
 * - GTSDL3 returns GtGetOutputHeight() divided by the scale of the
 *   display, rounded, at least 1, as it was at the last drawing, resize or
 *   change of scale of the window. It follows the size of the window, not
 *   the number of rows.
 * - GTANSI returns 0.
 *
 * $NOTES$
 * GtGetLogicalHeight() only reads the height. An argument is ignored and
 * raises no error.
 *
 * GtGetLogicalHeight() needs a screen driver. Without one it raises error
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
 * GtGetLogicalWidth(), GtGetScreenHeight(), GtGetWindowHeight(), GtGetOutputHeight(), GtGetDesktopHeight(), GtGetViewportHeight(), GtGetDisplayScale(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nHeight := GtGetLogicalHeight()

   s_Check( 'Result is a number             ', ValType( nHeight ), "N" )
   s_Check( 'Result is not negative         ', nHeight >= 0, .T. )
   s_Check( 'Same as GtGetScreenHeight()    ', nHeight, GtGetScreenHeight() )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: height > 0     ', nHeight > 0, .T. )
   ELSE
      s_Check( 'Text driver: height is 0       ', nHeight, 0 )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetLogicalHeight( 1 ), nHeight )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetLogicalHeight( "x" ) } ), 0 )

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
