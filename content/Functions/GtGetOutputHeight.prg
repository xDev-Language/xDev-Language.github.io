/*
 * $DOC$
 * $NAME$
 * GtGetOutputHeight()
 *
 * $ONELINER$
 * Return the height of the drawn output of the window in device pixels
 *
 * $SYNTAX$
 * GtGetOutputHeight() --> nHeight
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of pixels the driver draws down the window. 0 in a text
 * terminal.
 *
 * $DESCRIPTION$
 * On a high-DPI screen the system can measure a window in units larger
 * than a pixel of the monitor. GtGetWindowHeight() returns the height of
 * the window in these units, GtGetOutputHeight() the number of pixels
 * really drawn. GtGetPixelDensity() tells how many pixels of the output
 * fall on one unit of the window. GtGetScreenHeight() returns the height
 * in the pixels the program uses for its graphics.
 *
 * - GTGLFW returns the height of the drawn image of the window in pixels,
 *   read from the window at every call. On a high-DPI screen it is larger
 *   than GtGetWindowHeight().
 * - GTSDL3 returns the height of its drawn output in pixels, as it was at
 *   the last drawing, resize or change of scale of the window.
 * - GTWVT returns the height of the inside of the window in pixels, the
 *   same value as GtGetWindowHeight(). Before the window exists it returns
 *   the number of rows times the height of a cell.
 * - GTXWC returns the number of rows times the height of a cell, the same
 *   value as GtGetScreenHeight().
 * - GTANSI returns 0.
 *
 * $NOTES$
 * GtGetOutputHeight() only reads the height. An argument is ignored and
 * raises no error.
 *
 * GtGetOutputHeight() needs a screen driver. Without one it raises error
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
 * GtGetOutputWidth(), GtGetPixelDensity(), GtGetScreenHeight(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nHeight := GtGetOutputHeight()

   s_Check( 'Result is a number             ', ValType( nHeight ), "N" )
   s_Check( 'Result is not negative         ', nHeight >= 0, .T. )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: height > 0     ', nHeight > 0, .T. )
   ELSE
      s_Check( 'Text driver: height is 0       ', nHeight, 0 )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetOutputHeight( 1 ), nHeight )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetOutputHeight( "x" ) } ), 0 )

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
