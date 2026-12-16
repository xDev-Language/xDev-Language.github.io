/*
 * $DOC$
 * $NAME$
 * GtGetViewMaxWidth()
 *
 * $ONELINER$
 * Return the largest number of columns of the screen
 *
 * $SYNTAX$
 * GtGetViewMaxWidth() --> nCols
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The largest number of columns the driver reports for its screen, an
 * integer. It is a count of cells, not a size in pixels. In every driver
 * of xDev it is the current number of columns.
 *
 * $DESCRIPTION$
 * GtGetViewMaxWidth() asks the driver for the largest number of columns
 * its screen can show. No driver of xDev keeps a separate maximum: each
 * returns the number of columns its screen has now, the same value as
 * GtGetViewportWidth() and normally `MaxCol() + 1`.
 *
 * - GTWVT, GTXWC, GTGLFW and GTSDL3 return the number of columns of their
 *   screen.
 * - GTANSI returns the number of columns of the terminal.
 *
 * The value is not the number of columns that would fit across the
 * monitor. GtGetDesktopCols() returns that. It is not a width in pixels
 * either: GtGetScreenWidth() and GtGetLogicalWidth() give the width of
 * the screen in the pixels of the graphics of the program,
 * GtGetWindowWidth() the inside of the window, GtGetOutputWidth() the
 * pixels really drawn and GtGetDesktopWidth() the width of the monitor.
 *
 * $NOTES$
 * GtGetViewMaxWidth() only reads the value. An argument is ignored and
 * raises no error.
 *
 * GtGetViewMaxWidth() needs a screen driver. Without one it raises error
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
 * GtGetViewMaxHeight(), GtGetViewportWidth(), GtGetDesktopCols(), GtGetScreenWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nCols := GtGetViewMaxWidth()

   s_Check( 'Result is a number             ', ValType( nCols ), "N" )
   s_Check( 'Result is not negative         ', nCols >= 0, .T. )
   s_Check( 'Same as GtGetViewportWidth()   ', nCols, GtGetViewportWidth() )
   s_Check( 'Same as MaxCol() + 1           ', nCols, MaxCol() + 1 )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: columns > 0    ', nCols > 0, .T. )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetViewMaxWidth( 1 ), nCols )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetViewMaxWidth( "x" ) } ), 0 )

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
