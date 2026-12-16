/*
 * $DOC$
 * $NAME$
 * GtGetDesktopDepth()
 *
 * $ONELINER$
 * Return the color depth of the desktop in bits per pixel
 *
 * $SYNTAX$
 * GtGetDesktopDepth() --> nBits
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of bits of color of one pixel of the desktop, an integer.
 * 0 when the driver does not know it.
 *
 * $DESCRIPTION$
 * GtGetDesktopDepth() tells how many colors the desktop shows. 24 bits
 * show any RGB color. The drivers count the bits in different ways, so
 * the same desktop can give 24 in one driver and 32 in another.
 *
 * - GTWVT returns the bits per pixel of the screen of Windows, read at
 *   each call. It is usually 32.
 * - GTXWC returns the default depth of the screen of the display, read
 *   when the driver starts. It is usually 24.
 * - GTSDL3 returns the bits per pixel of the desktop mode of the monitor
 *   that shows the window, or 32 when the mode is not known.
 * - GTGLFW returns the sum of the red, green and blue bits of the current
 *   video mode of the monitor that shows the largest part of the window,
 *   usually 24. It returns 0 when the monitor reports no video mode.
 * - GTANSI returns the colors of the terminal: 24 for RGB colors, 8 for
 *   256 colors and 4 for 16 colors. On Windows it is always 24. On Linux
 *   it is 24 when the variable COLORTERM contains "truecolor" or "24bit"
 *   or TERM contains "direct", 8 when TERM contains "256color", otherwise 4.
 *
 * $NOTES$
 * GtGetDesktopDepth() only reads the value. An argument given to it is
 * ignored.
 *
 * GtGetDesktopDepth() needs a screen driver. Without one it raises an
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
 * GtGetDesktopWidth(), GtGetDesktopHeight(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nBits := GtGetDesktopDepth()

   s_Check( 'GtGetDesktopDepth() is numeric  ', ValType( nBits ), "N" )
   s_Check( 'Depth is not negative           ', nBits >= 0, .T. )
   s_Check( 'Text driver gives 4, 8 or 24    ', IIF( GtIsGraphic(), .T., nBits == 4 .OR. nBits == 8 .OR. nBits == 24 ), .T. )
   s_Check( 'Argument ignored, no error      ', s_ErrorCode( {|| GtGetDesktopDepth( 1 ) } ), 0 )

   ? "Bits per pixel of the desktop:", nBits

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
