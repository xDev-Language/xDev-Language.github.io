/*
 * $DOC$
 * $NAME$
 * GtGetViewportWidth()
 *
 * $ONELINER$
 * Return the number of columns of the screen
 *
 * $SYNTAX$
 * GtGetViewportWidth() --> nCols
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of columns of the screen of the driver, an integer. It is a
 * count of cells, not a size in pixels.
 *
 * $DESCRIPTION$
 * GtGetViewportWidth() returns how many columns of text the screen of the
 * driver has now. Every driver gives the value in cells, the graphic ones
 * too. It is normally the same as `MaxCol() + 1`, and it changes when the
 * number of columns changes.
 *
 * The other width functions return pixels:
 *
 * - GtGetScreenWidth() and GtGetLogicalWidth() return the width of the
 *   screen in the pixels in which the program gives its graphics.
 * - GtGetWindowWidth() returns the width of the inside of the window.
 * - GtGetOutputWidth() returns the number of pixels the driver really
 *   draws.
 * - GtGetDesktopWidth() returns the width of the monitor, and
 *   GtGetDesktopCols() how many columns would fit across it.
 *
 * Drivers:
 *
 * - GTWVT, GTXWC, GTGLFW and GTSDL3 return the number of columns of their
 *   screen.
 * - GTANSI returns the number of columns of the terminal.
 *
 * Every driver returns the same value as GtGetViewMaxWidth().
 *
 * $NOTES$
 * GtGetViewportWidth() only reads the value. An argument is ignored and
 * raises no error.
 *
 * GtGetViewportWidth() needs a screen driver. Without one it raises error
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
 * GtGetViewportHeight(), GtGetViewMaxWidth(), GtGetLogicalWidth(), GtGetScreenWidth(), GtGetWindowWidth(), GtGetDesktopCols(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nCols := GtGetViewportWidth()

   s_Check( 'Result is a number             ', ValType( nCols ), "N" )
   s_Check( 'Result is not negative         ', nCols >= 0, .T. )
   s_Check( 'Same as MaxCol() + 1           ', nCols, MaxCol() + 1 )
   s_Check( 'Same as GtGetViewMaxWidth()    ', nCols, GtGetViewMaxWidth() )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: columns > 0    ', nCols > 0, .T. )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetViewportWidth( 1 ), nCols )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetViewportWidth( "x" ) } ), 0 )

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
