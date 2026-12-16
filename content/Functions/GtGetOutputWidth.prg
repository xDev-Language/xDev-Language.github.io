/*
 * $DOC$
 * $NAME$
 * GtGetOutputWidth()
 *
 * $ONELINER$
 * Return the width of the drawn output of the window in device pixels
 *
 * $SYNTAX$
 * GtGetOutputWidth() --> nWidth
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of pixels the driver draws across the window. 0 in a text
 * terminal.
 *
 * $DESCRIPTION$
 * On a high-DPI screen the system can measure a window in units larger
 * than a pixel of the monitor. GtGetWindowWidth() returns the width of
 * the window in these units, GtGetOutputWidth() the number of pixels
 * really drawn. GtGetPixelDensity() tells how many pixels of the output
 * fall on one unit of the window. GtGetScreenWidth() returns the width in
 * the pixels the program uses for its graphics.
 *
 * - GTGLFW returns the width of the drawn image of the window in pixels,
 *   read from the window at every call. On a high-DPI screen it is larger
 *   than GtGetWindowWidth().
 * - GTSDL3 returns the width of its drawn output in pixels, as it was at
 *   the last drawing, resize or change of scale of the window.
 * - GTWVT returns the width of the inside of the window in pixels, the
 *   same value as GtGetWindowWidth(). Before the window exists it returns
 *   the number of columns times the width of a cell.
 * - GTXWC returns the number of columns times the width of a cell, the
 *   same value as GtGetScreenWidth().
 * - GTANSI returns 0.
 *
 * $NOTES$
 * GtGetOutputWidth() only reads the width. An argument is ignored and
 * raises no error.
 *
 * GtGetOutputWidth() needs a screen driver. Without one it raises error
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
 * GtGetOutputHeight(), GtGetPixelDensity(), GtGetScreenWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nWidth := GtGetOutputWidth()

   s_Check( 'Result is a number             ', ValType( nWidth ), "N" )
   s_Check( 'Result is not negative         ', nWidth >= 0, .T. )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: width > 0      ', nWidth > 0, .T. )
   ELSE
      s_Check( 'Text driver: width is 0        ', nWidth, 0 )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetOutputWidth( 1 ), nWidth )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetOutputWidth( "x" ) } ), 0 )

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
