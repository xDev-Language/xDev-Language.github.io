/*
 * $DOC$
 * $NAME$
 * GEllipse()
 *
 * $ONELINER$
 * Draw an ellipse or a circle in pixels, as an outline or filled
 *
 * $SYNTAX$
 * GEllipse( nY, nX, nRadiusY, nRadiusX, nColor, [lFilled] ) --> NIL
 *
 * $ARGUMENTS$
 * `nY`, `nX`: the row (y) and the column (x) of the center in pixels,
 * counted from 0 at the top left corner of the screen.
 *
 * `nRadiusY`: the vertical radius in pixels, from the center to the top
 * and to the bottom.
 *
 * `nRadiusX`: the horizontal radius in pixels, from the center to the
 * left and to the right. With the same two radii the shape is a circle.
 *
 * `nColor`: the color as `0xRRGGBB`, red in the highest byte, as
 * GMakeColor() returns it. Only the lowest 24 bits are used. It is not an
 * index of the palette of SetColor().
 *
 * `lFilled`: `.T.` fills the ellipse with `nColor`. `.F.` or NIL draws
 * only the outline. The default is `.F.`.
 *
 * The first five arguments are required. A number with a fraction is cut
 * to its whole part.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GEllipse() draws an ellipse around a center, with the axes parallel to
 * the borders of the screen. It reaches from `nY - nRadiusY` to
 * `nY + nRadiusY` and from `nX - nRadiusX` to `nX + nRadiusX`, both ends
 * included, so it is `2 * nRadiusX + 1` pixels wide. The outline is one
 * pixel wide. The pixels are those of the drawing surface of the screen,
 * which GtGetScreenWidth() and GtGetScreenHeight() measure. The parts
 * outside the screen, or outside the area set by GSetClip(), are cut off.
 *
 * Special radii:
 *
 * - A radius of 0 gives a line: `nRadiusY` 0 a horizontal line,
 *   `nRadiusX` 0 a vertical line, both 0 one pixel at the center.
 * - A negative radius draws nothing and raises no error.
 *
 * The ellipse is drawn on the same surface as the text. It stays when the
 * window is covered and shown again. When the program later writes a
 * cell with another character or another color, the driver draws that
 * cell again and covers the ellipse in it. A cell that gets the same
 * character and color as before is not drawn again, so the ellipse stays
 * there, also after CLS on a screen that is already empty. GtSetPalette()
 * draws all cells again and covers the whole drawing. A new screen size,
 * for example from SetMode(), starts an empty surface.
 *
 * What the drivers do:
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW draw the ellipse. Text written before
 *   the call is shown first, so the ellipse comes over it.
 * - The drivers round the points of the outline in their own way, so
 *   single pixels of a curve can differ between them. The four points at
 *   the ends of the axes are the same everywhere.
 * - GTWVT counts the pixels at a display scale of 100 %. With a larger
 *   scale one pixel covers several pixels of the monitor.
 * - GTXWC and GTGLFW know the XOR mode of GDrawMode(), in which the
 *   pixels are mixed with the screen by XOR. GTWVT and GTSDL3 always
 *   draw in the SOLID mode.
 * - GTANSI has no pixels. It draws nothing and raises no error.
 *
 * Many drawing calls between GDispBegin() and GDispEnd() are shown on the
 * window at once.
 *
 * $NOTES$
 * The arguments follow the order row, then column, as in GPutPixel(), and
 * the vertical radius comes before the horizontal one.
 *
 * GTWVT opens its window, when it is not open yet, before it draws.
 *
 * GEllipse() needs a screen driver. Without one it raises error 1901,
 * before the arguments are checked. With a driver, one of the first five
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
 * GRect(), GLine(), GFloodFill(), GPutPixel(), GGetPixel(), GMakeColor(), GDrawMode(), GSetClip(), GtIsGraphic(), GtGetScreenWidth(), GtGetScreenHeight()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nLine := 0xE0C040
   LOCAL nFill := 0x2080C0
   LOCAL nDot  := 0xC04020

   // the drawing stays right of the text of the checks
   s_Check( 'GEllipse() gives NIL           ', GEllipse( 60, 480, 20, 40, nLine ), NIL )

   IF GtIsGraphic()
      // the ends of the axes of the outline
      s_Check( 'Outline: top point             ', GGetPixel( 40, 480 ), nLine )
      s_Check( 'Outline: bottom point          ', GGetPixel( 80, 480 ), nLine )
      s_Check( 'Outline: left point            ', GGetPixel( 60, 440 ), nLine )
      s_Check( 'Outline: right point           ', GGetPixel( 60, 520 ), nLine )
      s_Check( 'Outline: the center is empty   ', GGetPixel( 60, 480 ) == nLine, .F. )

      // a filled circle inside the outline
      GEllipse( 60, 480, 10, 10, nFill, .T. )
      s_Check( 'Filled: the center             ', GGetPixel( 60, 480 ), nFill )
      s_Check( 'Filled: inside the edge        ', GGetPixel( 60, 489 ), nFill )
      s_Check( 'Filled: outside the edge       ', GGetPixel( 60, 491 ) == nFill, .F. )

      // both radii 0: one pixel
      GEllipse( 110, 440, 0, 0, nDot )
      s_Check( 'Radii 0: one pixel             ', GGetPixel( 110, 440 ), nDot )
      s_Check( 'Radii 0: the next one is empty ', GGetPixel( 110, 441 ) == nDot, .F. )

      // a negative radius draws nothing
      GEllipse( 110, 500, -1, 5, nDot, .T. )
      s_Check( 'Negative radius: nothing       ', GGetPixel( 110, 500 ) == nDot, .F. )
   ELSE
      s_Check( 'Text driver: nothing to read   ', GGetPixel( 40, 480 ), 0 )
   ENDIF

   s_Check( 'No argument: error 1102        ', s_ErrorCode( {|| GEllipse() } ), 1102 )
   s_Check( 'No color: error 1102           ', s_ErrorCode( {|| GEllipse( 9, 9, 5, 5 ) } ), 1102 )
   s_Check( 'Text radius: error 1102        ', s_ErrorCode( {|| GEllipse( 9, 9, "5", 5, 0 ) } ), 1102 )
   s_Check( 'Number lFilled: error 1102     ', s_ErrorCode( {|| GEllipse( 9, 9, 5, 5, 0, 1 ) } ), 1102 )
   s_Check( 'NIL lFilled is allowed         ', s_ErrorCode( {|| GEllipse( 0, 0, 0, 0, 0, NIL ) } ), 0 )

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
