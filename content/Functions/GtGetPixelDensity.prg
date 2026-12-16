/*
 * $DOC$
 * $NAME$
 * GtGetPixelDensity()
 *
 * $ONELINER$
 * Return the number of output pixels on one unit of the window
 *
 * $SYNTAX$
 * GtGetPixelDensity() --> nDensity
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The pixel density of the window as a number with decimals, 1.0 when the
 * window is measured in the same pixels it draws. 0 in a text terminal.
 *
 * $DESCRIPTION$
 * On a high-DPI screen the system can measure a window in units larger
 * than a pixel of the monitor. The pixel density tells how many drawn
 * pixels fall on one such unit: GtGetOutputWidth() compared with
 * GtGetWindowWidth(). It is not the scale of the display chosen in the
 * settings of the system, which GtGetDisplayScale() returns.
 *
 * - GTGLFW returns GtGetOutputWidth() divided by GtGetWindowWidth(), read
 *   from the window at every call. It returns 1.0 when the width of the
 *   window is 0. Only the widths are compared.
 * - GTSDL3 returns the density the system reports for the window, as it
 *   was at the last drawing, resize or change of scale of the window.
 * - GTWVT and GTXWC always return 1.0: they measure the window in the
 *   pixels they draw. GTWVT shows the scale of a display with
 *   GtGetDisplayScale().
 * - GTANSI returns 0.
 *
 * $NOTES$
 * GtGetPixelDensity() only reads the density. An argument is ignored and
 * raises no error.
 *
 * GtGetPixelDensity() needs a screen driver. Without one it raises error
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
 * GtGetOutputWidth(), GtGetOutputHeight(), GtGetScreenWidth(), GtGetScreenHeight(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nDensity := GtGetPixelDensity()

   s_Check( 'Result is a number             ', ValType( nDensity ), "N" )
   s_Check( 'Result is not negative         ', nDensity >= 0, .T. )

   IF GtIsGraphic()
      // The value depends on the machine, so only its sign is checked
      s_Check( 'Graphic driver: density > 0    ', nDensity > 0, .T. )
   ELSE
      s_Check( 'Text driver: density is 0      ', nDensity, 0 )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetPixelDensity( 1 ), nDensity )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetPixelDensity( "x" ) } ), 0 )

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
