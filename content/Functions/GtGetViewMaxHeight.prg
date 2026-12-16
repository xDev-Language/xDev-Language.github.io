/*
 * $DOC$
 * $NAME$
 * GtGetViewMaxHeight()
 *
 * $ONELINER$
 * Return the largest number of rows of the screen
 *
 * $SYNTAX$
 * GtGetViewMaxHeight() --> nRows
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The largest number of rows the driver reports for its screen, an
 * integer. It is a count of cells, not a size in pixels. In every driver
 * of xDev it is the current number of rows.
 *
 * $DESCRIPTION$
 * GtGetViewMaxHeight() asks the driver for the largest number of rows its
 * screen can show. No driver of xDev keeps a separate maximum: each
 * returns the number of rows its screen has now, the same value as
 * GtGetViewportHeight() and normally `MaxRow() + 1`.
 *
 * - GTWVT, GTXWC, GTGLFW and GTSDL3 return the number of rows of their
 *   screen.
 * - GTANSI returns the number of rows of the terminal.
 *
 * The value is not the number of rows that would fit on the monitor.
 * GtGetDesktopRows() returns that. It is not a height in pixels either:
 * GtGetScreenHeight() and GtGetLogicalHeight() give the height of the
 * screen in the pixels of the graphics of the program,
 * GtGetWindowHeight() the inside of the window, GtGetOutputHeight() the
 * pixels really drawn and GtGetDesktopHeight() the height of the monitor.
 *
 * $NOTES$
 * GtGetViewMaxHeight() only reads the value. An argument is ignored and
 * raises no error.
 *
 * GtGetViewMaxHeight() needs a screen driver. Without one it raises error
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
 * GtGetViewMaxWidth(), GtGetViewportHeight(), GtGetDesktopRows(), GtGetScreenHeight(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nRows := GtGetViewMaxHeight()

   s_Check( 'Result is a number             ', ValType( nRows ), "N" )
   s_Check( 'Result is not negative         ', nRows >= 0, .T. )
   s_Check( 'Same as GtGetViewportHeight()  ', nRows, GtGetViewportHeight() )
   s_Check( 'Same as MaxRow() + 1           ', nRows, MaxRow() + 1 )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: rows > 0       ', nRows > 0, .T. )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetViewMaxHeight( 1 ), nRows )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetViewMaxHeight( "x" ) } ), 0 )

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
