/*
 * $DOC$
 * $NAME$
 * GtGetDesktopWidth()
 *
 * $ONELINER$
 * Return the width of the desktop in pixels
 *
 * $SYNTAX$
 * GtGetDesktopWidth() --> nWidth
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The width of the desktop in pixels, an integer. 0 when the driver does
 * not know it, as in a text terminal.
 *
 * $DESCRIPTION$
 * GtGetDesktopWidth() asks the screen driver how wide the desktop is.
 * With GtGetDesktopHeight() it tells how large a window can be. The
 * driver reads the value again at each call, so a new resolution is seen
 * at once.
 *
 * - GTWVT returns the width of the primary monitor of Windows, in the
 *   pixels of the monitor.
 * - GTXWC returns the width of the whole screen of the display. With
 *   several monitors this is the width of all of them together.
 * - GTSDL3 returns the width of the monitor that shows the window, as the
 *   system reports the bounds of that monitor.
 * - GTGLFW returns the width of the current video mode of the monitor that
 *   shows the largest part of the window, or of the primary monitor. It
 *   returns 0 when the monitor reports no video mode.
 * - GTANSI returns 0: the terminal does not report the desktop.
 *
 * $NOTES$
 * GTWVT gives other sizes, such as GtGetFontWidth(), in logical pixels of
 * 1/96 inch. The width of the desktop is not converted. On a scaled
 * display one logical pixel takes GtGetDisplayScale() pixels of the
 * monitor, so the desktop looks wider than in logical pixels.
 *
 * GtGetDesktopWidth() only reads the value. An argument given to it is
 * ignored.
 *
 * GtGetDesktopWidth() needs a screen driver. Without one it raises an
 * error.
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
 * GtGetDesktopHeight(), GtGetDesktopCols(), GtGetDisplayScale(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nWidth := GtGetDesktopWidth()

   s_Check( 'GtGetDesktopWidth() is numeric  ', ValType( nWidth ), "N" )
   s_Check( 'Width is not negative           ', nWidth >= 0, .T. )
   s_Check( 'Text driver gives 0             ', IIF( GtIsGraphic(), 0, nWidth ), 0 )
   s_Check( 'Argument ignored, no error      ', s_ErrorCode( {|| GtGetDesktopWidth( 1 ) } ), 0 )

   ? "Desktop width in pixels:", nWidth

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
