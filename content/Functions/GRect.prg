/*
 * $DOC$
 * $NAME$
 * GRect()
 *
 * $ONELINER$
 * Draw a rectangle in pixels, as an outline or filled
 *
 * $SYNTAX$
 * GRect( nTop, nLeft, nBottom, nRight, nColor, [lFilled] ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the row (y) and the column (x) of one corner in
 * pixels, counted from 0 at the top left corner of the screen.
 *
 * `nBottom`, `nRight`: the row (y) and the column (x) of the opposite
 * corner. The corners may be given in any order, the drivers sort them.
 *
 * `nColor`: the color as `0xRRGGBB`, red in the highest byte, as
 * GMakeColor() returns it. Only the lowest 24 bits are used. It is not an
 * index of the palette of SetColor().
 *
 * `lFilled`: `.T.` fills the rectangle with `nColor`. `.F.` or NIL draws
 * only the outline. The default is `.F.`.
 *
 * The first five arguments are required. A number with a fraction is cut
 * to its whole part.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GRect() draws a rectangle with the sides parallel to the borders of the
 * screen. Both corners belong to it, so the rectangle is
 * `Abs( nRight - nLeft ) + 1` pixels wide and `Abs( nBottom - nTop ) + 1`
 * pixels high. The outline is one pixel wide. When the corners are on
 * one row or one column, the result is a line. The pixels are those of
 * the drawing surface of the screen, which GtGetScreenWidth() and
 * GtGetScreenHeight() measure. The parts outside the screen, or outside
 * the area set by GSetClip(), are cut off.
 *
 * The rectangle is drawn on the same surface as the text. It stays when
 * the window is covered and shown again. When the program later writes a
 * cell with another character or another color, the driver draws that
 * cell again and covers the rectangle in it. A cell that gets the same
 * character and color as before is not drawn again, so the rectangle
 * stays there, also after CLS on a screen that is already empty.
 * GtSetPalette() draws all cells again and covers the whole drawing. A
 * new screen size, for example from SetMode(), starts an empty surface.
 *
 * What the drivers do:
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW draw the rectangle. Text written
 *   before the call is shown first, so the rectangle comes over it.
 * - GTWVT counts the pixels at a display scale of 100 %. With a larger
 *   scale one pixel covers several pixels of the monitor.
 * - GTXWC and GTGLFW know the XOR mode of GDrawMode(). They draw every
 *   pixel of the rectangle once, also the corners of the outline, so the
 *   same call a second time gives the old pixels back. GTWVT and GTSDL3
 *   always draw in the SOLID mode.
 * - GTANSI has no pixels. It draws nothing and raises no error.
 *
 * Many drawing calls between GDispBegin() and GDispEnd() are shown on the
 * window at once.
 *
 * $NOTES$
 * A filled rectangle in the color of the background is a way to erase a
 * part of a drawing. The text cells under it are not drawn again.
 *
 * GTWVT opens its window, when it is not open yet, before it draws.
 *
 * GRect() needs a screen driver. Without one it raises error 1901, before
 * the arguments are checked. With a driver, one of the first five
 * arguments that is missing or not a number, or `lFilled` that is neither
 * logical nor NIL, raises argument error 1102 and nothing is drawn.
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
 * GLine(), GEllipse(), GPutPixel(), GGetPixel(), GFloodFill(), GMakeColor(), GDrawMode(), GSetClip(), GtIsGraphic(), GtGetScreenWidth(), GtGetScreenHeight()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nFill := 0x2080C0
   LOCAL nLine := 0xE0C040
   LOCAL nSwap := 0x40A040

   // the drawing stays right of the text of the checks
   s_Check( 'GRect() gives NIL              ', GRect( 20, 420, 40, 460, nFill, .T. ), NIL )

   IF GtIsGraphic()
      s_Check( 'Filled: the middle             ', GGetPixel( 30, 440 ), nFill )
      s_Check( 'Filled: a corner               ', GGetPixel( 40, 460 ), nFill )
      s_Check( 'Filled: right of the corner    ', GGetPixel( 40, 461 ) == nFill, .F. )

      // the outline only, lFilled omitted
      GRect( 60, 420, 80, 460, nLine )
      s_Check( 'Outline: top left corner       ', GGetPixel( 60, 420 ), nLine )
      s_Check( 'Outline: bottom right corner   ', GGetPixel( 80, 460 ), nLine )
      s_Check( 'Outline: a side                ', GGetPixel( 70, 420 ), nLine )
      s_Check( 'Outline: the middle is empty   ', GGetPixel( 70, 440 ) == nLine, .F. )

      // the corners in the other order
      GRect( 120, 500, 100, 470, nSwap, .T. )
      s_Check( 'Corners swapped: the middle    ', GGetPixel( 110, 485 ), nSwap )

      // .F. is the same as no lFilled
      GRect( 60, 480, 80, 520, nLine, .F. )
      s_Check( '.F.: the middle is empty       ', GGetPixel( 70, 500 ) == nLine, .F. )

      s_Check( 'Partly out of the screen       ', s_ErrorCode( {|| GRect( -20, 530, 10, 560, nLine, .T. ) } ), 0 )
   ELSE
      s_Check( 'Text driver: nothing to read   ', GGetPixel( 30, 440 ), 0 )
   ENDIF

   s_Check( 'No argument: error 1102        ', s_ErrorCode( {|| GRect() } ), 1102 )
   s_Check( 'No color: error 1102           ', s_ErrorCode( {|| GRect( 0, 0, 9, 9 ) } ), 1102 )
   s_Check( 'Text color: error 1102         ', s_ErrorCode( {|| GRect( 0, 0, 9, 9, "0" ) } ), 1102 )
   s_Check( 'Number lFilled: error 1102     ', s_ErrorCode( {|| GRect( 0, 0, 9, 9, 0, 1 ) } ), 1102 )
   s_Check( 'NIL lFilled is allowed         ', s_ErrorCode( {|| GRect( 0, 0, 0, 0, 0, NIL ) } ), 0 )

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
