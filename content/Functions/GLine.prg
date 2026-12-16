/*
 * $DOC$
 * $NAME$
 * GLine()
 *
 * $ONELINER$
 * Draw a line in pixels
 *
 * $SYNTAX$
 * GLine( nTop, nLeft, nBottom, nRight, nColor ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the row (y) and the column (x) of the first end point
 * in pixels, counted from 0 at the top left corner of the screen.
 *
 * `nBottom`, `nRight`: the row (y) and the column (x) of the other end
 * point. It may lie above or left of the first one.
 *
 * `nColor`: the color as `0xRRGGBB`, red in the highest byte, as
 * GMakeColor() returns it. Only the lowest 24 bits are used, so -1 is
 * white. It is not an index of the palette of SetColor().
 *
 * All five arguments are required. A number with a fraction is cut to
 * its whole part.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GLine() draws a straight line one pixel wide between two points. Both
 * end points belong to the line. When the two points are the same, one
 * pixel is drawn. The pixels are those of the drawing surface of the
 * screen, which GtGetScreenWidth() and GtGetScreenHeight() measure. The
 * parts of the line outside the screen, or outside the area set by
 * GSetClip(), are cut off.
 *
 * The line is drawn on the same surface as the text. It stays when the
 * window is covered and shown again. When the program later writes a
 * cell with another character or another color, the driver draws that
 * cell again and covers the line in it. A cell that gets the same
 * character and color as before is not drawn again, so the line stays
 * there, also after CLS on a screen that is already empty. GtSetPalette()
 * draws all cells again and covers the whole drawing. A new screen size,
 * for example from SetMode(), starts an empty surface.
 *
 * What the drivers do:
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW draw the line. Text written before
 *   the call is shown first, so the line comes over it.
 * - GTWVT counts the pixels at a display scale of 100 %. With a larger
 *   scale one pixel of the line covers several pixels of the monitor.
 * - GTXWC and GTGLFW know the XOR mode of GDrawMode(). In it every pixel
 *   of the line is mixed with the screen by XOR, so the same call a second
 *   time gives the old pixels back. GTWVT and GTSDL3 always draw in the
 *   SOLID mode.
 * - A slanted line can differ by a pixel between the drivers, since they
 *   do not round the same way. Horizontal, vertical and exact diagonal
 *   lines are the same everywhere.
 * - GTANSI has no pixels. It draws nothing and raises no error.
 *
 * Many drawing calls between GDispBegin() and GDispEnd() are shown on the
 * window at once.
 *
 * $NOTES$
 * GTWVT opens its window, when it is not open yet, before it draws.
 *
 * GLine() needs a screen driver. Without one it raises error 1901, before
 * the arguments are checked. With a driver, an argument that is missing
 * or not a number raises argument error 1102 and nothing is drawn.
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
 * GRect(), GEllipse(), GPutPixel(), GGetPixel(), GFloodFill(), GMakeColor(), GDrawMode(), GSetClip(), GtIsGraphic(), GtGetScreenWidth(), GtGetScreenHeight()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nColor := 0x2080C0
   LOCAL nOther := 0xC04020

   // the drawing stays right of the text of the checks
   s_Check( 'GLine() gives NIL              ', GLine( 20, 420, 20, 520, nColor ), NIL )

   IF GtIsGraphic()
      s_Check( 'First end point is drawn       ', GGetPixel( 20, 420 ), nColor )
      s_Check( 'Last end point is drawn        ', GGetPixel( 20, 520 ), nColor )
      s_Check( 'A pixel between is drawn       ', GGetPixel( 20, 470 ), nColor )
      s_Check( 'A pixel after the end is not   ', GGetPixel( 20, 521 ) == nColor, .F. )

      // an exact diagonal, given from the lower end
      GLine( 70, 470, 30, 430, nOther )
      s_Check( 'Diagonal: middle pixel         ', GGetPixel( 50, 450 ), nOther )

      // one point only
      GLine( 90, 440, 90, 440, nOther )
      s_Check( 'Same points: one pixel         ', GGetPixel( 90, 440 ), nOther )

      // only the lowest 24 bits of the color count
      GLine( 100, 420, 100, 520, 0x1FF8040 )
      s_Check( 'Color above 0xFFFFFF is cut    ', GGetPixel( 100, 470 ), 0xFF8040 )

      // a line partly outside the screen raises no error
      s_Check( 'Line out of the screen         ', s_ErrorCode( {|| GLine( -50, 530, 110, 530, nColor ) } ), 0 )
   ELSE
      s_Check( 'Text driver: nothing to read   ', GGetPixel( 20, 420 ), 0 )
   ENDIF

   s_Check( 'No argument: error 1102        ', s_ErrorCode( {|| GLine() } ), 1102 )
   s_Check( 'No color: error 1102           ', s_ErrorCode( {|| GLine( 0, 0, 9, 9 ) } ), 1102 )
   s_Check( 'NIL color: error 1102          ', s_ErrorCode( {|| GLine( 0, 0, 9, 9, NIL ) } ), 1102 )
   s_Check( 'Text nTop: error 1102          ', s_ErrorCode( {|| GLine( "0", 0, 9, 9, 0 ) } ), 1102 )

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
