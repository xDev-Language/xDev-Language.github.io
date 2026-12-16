/*
 * $DOC$
 * $NAME$
 * GtGetDisplayScale()
 *
 * $ONELINER$
 * Return the scale of the display set by the system
 *
 * $SYNTAX$
 * GtGetDisplayScale() --> nScale
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The scale as a number with decimals: 1 for 96 DPI, 1.25 for 120 DPI,
 * 1.5 for 144 DPI, 2 for 192 DPI. 0 when the driver does not know it, as
 * in a text terminal.
 *
 * $DESCRIPTION$
 * The system enlarges text and windows on a display with many pixels per
 * inch. GtGetDisplayScale() returns this factor, so a program can make its
 * own pictures and sizes larger by the same amount.
 *
 * - GTWVT returns the DPI of the monitor that shows the window divided by
 *   96. Before the window opens it uses the DPI of the system. The value
 *   changes when the window moves to a monitor with another scale.
 * - GTXWC returns the DPI that the desktop publishes in its settings
 *   divided by 96, else the DPI set in the resources of the display
 *   divided by 96, else 1. The value is the same for every monitor.
 * - GTSDL3 returns the scale that the system reports for the window. The
 *   driver reads it again when it draws the window and when the scale
 *   changes.
 * - GTGLFW returns the horizontal content scale of the window, read at
 *   each call, or 1 when the system reports none.
 * - GTANSI returns 0: the terminal does not report a scale.
 *
 * $NOTES$
 * GTWVT gives sizes in logical pixels of 1/96 inch, for example
 * GtGetFontSize() and GtGetFontWidth(). One logical pixel takes
 * GtGetDisplayScale() pixels of the monitor.
 *
 * GtGetDisplayScale() only reads the value. An argument given to it is
 * ignored.
 *
 * GtGetDisplayScale() needs a screen driver. Without one it raises an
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
 * GtGetDesktopWidth(), GtGetFontSize(), GtGetFontWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nScale := GtGetDisplayScale()

   s_Check( 'GtGetDisplayScale() is numeric  ', ValType( nScale ), "N" )
   s_Check( 'Scale is not negative           ', nScale >= 0, .T. )
   s_Check( 'Text driver gives 0             ', IIF( GtIsGraphic(), 0, nScale ), 0 )
   s_Check( 'Argument ignored, no error      ', s_ErrorCode( {|| GtGetDisplayScale( 1 ) } ), 0 )

   ? "Display scale:", nScale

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
