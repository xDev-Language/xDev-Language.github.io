/*
 * $DOC$
 * $NAME$
 * GtGetDesktopCols()
 *
 * $ONELINER$
 * Return the number of columns that fit across the desktop
 *
 * $SYNTAX$
 * GtGetDesktopCols() --> nCols
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of whole cells that fit across the desktop, an integer.
 * 0 when the driver does not know it.
 *
 * $DESCRIPTION$
 * GtGetDesktopCols() tells how many columns a window as wide as the
 * desktop would have. The driver divides the width of the desktop by the
 * width of a cell and drops the fraction.
 *
 * - GTWVT divides the width of the primary monitor of Windows by the width
 *   of a cell of the current font, both in the pixels of the monitor.
 *   GtSetFont() changes the result.
 * - GTXWC divides the width of the whole screen of the display by the
 *   width of a cell of the current font. GtSetFont() changes the result.
 * - GTSDL3 divides the width of the monitor that shows the window by the
 *   cell of 9 pixels multiplied by the scale of the content of the window.
 * - GTGLFW divides the width of the current video mode of the monitor that
 *   shows the largest part of the window by the cell of 9 pixels. It
 *   returns 0 when the monitor reports no video mode.
 * - GTANSI returns the number of columns of the terminal, the same as
 *   `MaxCol() + 1`.
 *
 * $NOTES$
 * In GTWVT on a scaled display `GtGetDesktopWidth() / GtGetFontWidth()`
 * differs from GtGetDesktopCols(): the font width is in logical pixels,
 * the desktop width in the pixels of the monitor. GtGetDesktopCols()
 * divides values of the same kind.
 *
 * GtGetDesktopCols() only reads the value. An argument given to it is
 * ignored.
 *
 * GtGetDesktopCols() needs a screen driver. Without one it raises an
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
 * GtGetDesktopRows(), GtGetDesktopWidth(), GtGetFontWidth(), GtSetFont()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nCols := GtGetDesktopCols()

   s_Check( 'GtGetDesktopCols() is numeric   ', ValType( nCols ), "N" )
   s_Check( 'Columns are not negative        ', nCols >= 0, .T. )
   s_Check( 'Text driver gives MaxCol() + 1  ', IIF( GtIsGraphic(), MaxCol() + 1, nCols ), MaxCol() + 1 )
   s_Check( 'Argument ignored, no error      ', s_ErrorCode( {|| GtGetDesktopCols( 1 ) } ), 0 )

   ? "Columns across the desktop:", nCols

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
