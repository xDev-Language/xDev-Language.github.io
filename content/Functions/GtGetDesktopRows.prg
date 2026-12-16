/*
 * $DOC$
 * $NAME$
 * GtGetDesktopRows()
 *
 * $ONELINER$
 * Return the number of rows that fit down the desktop
 *
 * $SYNTAX$
 * GtGetDesktopRows() --> nRows
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of whole cells that fit down the desktop, an integer.
 * 0 when the driver does not know it.
 *
 * $DESCRIPTION$
 * GtGetDesktopRows() tells how many rows a window as high as the desktop
 * would have. The driver divides the height of the desktop by the height
 * of a cell and drops the fraction. The title bar and the frame of the
 * window are not taken into account.
 *
 * - GTWVT divides the height of the primary monitor of Windows by the
 *   height of a cell of the current font, both in the pixels of the
 *   monitor. GtSetFont() changes the result.
 * - GTXWC divides the height of the whole screen of the display by the
 *   height of a cell of the current font. GtSetFont() changes the result.
 * - GTSDL3 divides the height of the monitor that shows the window by the
 *   cell of 18 pixels multiplied by the scale of the content of the
 *   window.
 * - GTGLFW divides the height of the current video mode of the monitor
 *   that shows the largest part of the window by the cell of 18 pixels.
 *   It returns 0 when the monitor reports no video mode.
 * - GTANSI returns the number of rows of the terminal, the same as
 *   `MaxRow() + 1`.
 *
 * $NOTES$
 * In GTWVT on a scaled display `GtGetDesktopHeight() / GtGetFontSize()`
 * differs from GtGetDesktopRows(): the font height is in logical pixels,
 * the desktop height in the pixels of the monitor. GtGetDesktopRows()
 * divides values of the same kind.
 *
 * GtGetDesktopRows() only reads the value. An argument given to it is
 * ignored.
 *
 * GtGetDesktopRows() needs a screen driver. Without one it raises an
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
 * GtGetDesktopCols(), GtGetDesktopHeight(), GtGetFontSize(), GtSetFont()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nRows := GtGetDesktopRows()

   s_Check( 'GtGetDesktopRows() is numeric   ', ValType( nRows ), "N" )
   s_Check( 'Rows are not negative           ', nRows >= 0, .T. )
   s_Check( 'Text driver gives MaxRow() + 1  ', IIF( GtIsGraphic(), MaxRow() + 1, nRows ), MaxRow() + 1 )
   s_Check( 'Argument ignored, no error      ', s_ErrorCode( {|| GtGetDesktopRows( 1 ) } ), 0 )

   ? "Rows down the desktop:", nRows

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
