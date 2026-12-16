/*
 * $DOC$
 * $NAME$
 * GtGetDesktopHeight()
 *
 * $ONELINER$
 * Return the height of the desktop in pixels
 *
 * $SYNTAX$
 * GtGetDesktopHeight() --> nHeight
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The height of the desktop in pixels, an integer. 0 when the driver does
 * not know it, as in a text terminal.
 *
 * $DESCRIPTION$
 * GtGetDesktopHeight() asks the screen driver how high the desktop is.
 * With GtGetDesktopWidth() it tells how large a window can be. The driver
 * reads the value again at each call, so a new resolution is seen at
 * once.
 *
 * - GTWVT returns the height of the primary monitor of Windows, in the
 *   pixels of the monitor.
 * - GTXWC returns the height of the whole screen of the display. With
 *   several monitors this is the height of all of them together.
 * - GTSDL3 returns the height of the monitor that shows the window, as the
 *   system reports the bounds of that monitor.
 * - GTGLFW returns the height of the current video mode of the monitor
 *   that shows the largest part of the window, or of the primary monitor.
 *   It returns 0 when the monitor reports no video mode.
 * - GTANSI returns 0: the terminal does not report the desktop.
 *
 * The height is the whole monitor or screen. Bars of the desktop, such as
 * the taskbar of Windows, are not taken away.
 *
 * $NOTES$
 * GTWVT gives other sizes, such as GtGetFontSize(), in logical pixels of
 * 1/96 inch. The height of the desktop is not converted. On a scaled
 * display one logical pixel takes GtGetDisplayScale() pixels of the
 * monitor, so the desktop looks higher than in logical pixels.
 *
 * GtGetDesktopHeight() only reads the value. An argument given to it is
 * ignored.
 *
 * GtGetDesktopHeight() needs a screen driver. Without one it raises an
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
 * GtGetDesktopWidth(), GtGetDesktopRows(), GtGetDisplayScale(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nHeight := GtGetDesktopHeight()

   s_Check( 'GtGetDesktopHeight() is numeric ', ValType( nHeight ), "N" )
   s_Check( 'Height is not negative          ', nHeight >= 0, .T. )
   s_Check( 'Text driver gives 0             ', IIF( GtIsGraphic(), 0, nHeight ), 0 )
   s_Check( 'Argument ignored, no error      ', s_ErrorCode( {|| GtGetDesktopHeight( 1 ) } ), 0 )

   ? "Desktop height in pixels:", nHeight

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
