/*
 * $DOC$
 * $NAME$
 * GtGetViewportHeight()
 *
 * $ONELINER$
 * Return the number of rows of the screen
 *
 * $SYNTAX$
 * GtGetViewportHeight() --> nRows
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of rows of the screen of the driver, an integer. It is a
 * count of cells, not a size in pixels.
 *
 * $DESCRIPTION$
 * GtGetViewportHeight() returns how many rows of text the screen of the
 * driver has now. Every driver gives the value in cells, the graphic ones
 * too. It is normally the same as `MaxRow() + 1`, and it changes when the
 * number of rows changes.
 *
 * The other height functions return pixels:
 *
 * - GtGetScreenHeight() and GtGetLogicalHeight() return the height of the
 *   screen in the pixels in which the program gives its graphics.
 * - GtGetWindowHeight() returns the height of the inside of the window.
 * - GtGetOutputHeight() returns the number of pixels the driver really
 *   draws.
 * - GtGetDesktopHeight() returns the height of the monitor, and
 *   GtGetDesktopRows() how many rows would fit on it.
 *
 * Drivers:
 *
 * - GTWVT, GTXWC, GTGLFW and GTSDL3 return the number of rows of their
 *   screen.
 * - GTANSI returns the number of rows of the terminal.
 *
 * Every driver returns the same value as GtGetViewMaxHeight().
 *
 * $NOTES$
 * GtGetViewportHeight() only reads the value. An argument is ignored and
 * raises no error.
 *
 * GtGetViewportHeight() needs a screen driver. Without one it raises error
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
 * GtGetViewportWidth(), GtGetViewMaxHeight(), GtGetLogicalHeight(), GtGetScreenHeight(), GtGetWindowHeight(), GtGetDesktopRows(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nRows := GtGetViewportHeight()

   s_Check( 'Result is a number             ', ValType( nRows ), "N" )
   s_Check( 'Result is not negative         ', nRows >= 0, .T. )
   s_Check( 'Same as MaxRow() + 1           ', nRows, MaxRow() + 1 )
   s_Check( 'Same as GtGetViewMaxHeight()   ', nRows, GtGetViewMaxHeight() )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: rows > 0       ', nRows > 0, .T. )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetViewportHeight( 1 ), nRows )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetViewportHeight( "x" ) } ), 0 )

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
