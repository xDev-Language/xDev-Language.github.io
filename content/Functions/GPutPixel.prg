/*
 * $DOC$
 * $NAME$
 * GPutPixel()
 *
 * $ONELINER$
 * Draw one pixel
 *
 * $SYNTAX$
 * GPutPixel( nY, nX, nColor ) --> NIL
 *
 * $ARGUMENTS$
 * `nY`: the row of the pixel, counted from 0 at the top of the screen.
 *
 * `nX`: the column of the pixel, counted from 0 at the left side of the
 * screen.
 *
 * `nColor`: the color as `0xRRGGBB`, red in the highest byte, as
 * GMakeColor() returns it. Only the lowest 24 bits are used, so -1 is
 * white. It is not an index of the palette of SetColor().
 *
 * All three arguments are required. A number with a fraction is cut to
 * its whole part.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GPutPixel() gives one pixel of the screen a color. The pixels are those
 * of the drawing surface of the screen, which GtGetScreenWidth() and
 * GtGetScreenHeight() measure. A pixel outside the screen, or outside the
 * area set by GSetClip(), is not drawn. This raises no error.
 *
 * GGetPixel() at the same position returns the new color.
 *
 * The pixel is drawn on the same surface as the text. It stays when the
 * window is covered and shown again. When the program later writes its
 * cell with another character or another color, the driver draws that
 * cell again and covers the pixel. A cell that gets the same character
 * and color as before is not drawn again, so the pixel stays there, also
 * after CLS on a screen that is already empty. GtSetPalette() draws all
 * cells again and covers the whole drawing. A new screen size, for
 * example from SetMode(), starts an empty surface.
 *
 * What the drivers do:
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW draw the pixel. Text written before
 *   the call is shown first, so the pixel comes over it.
 * - GTWVT counts the pixels at a display scale of 100 %. With a larger
 *   scale the pixel covers several pixels of the monitor.
 * - GTXWC and GTGLFW know the XOR mode of GDrawMode(). In it the new
 *   color is the old color XOR `nColor`, so the same call a second time
 *   gives the old color back. GTWVT and GTSDL3 always draw in the SOLID
 *   mode.
 * - GTANSI has no pixels. It draws nothing and raises no error.
 *
 * Drawing many pixels one by one is slow, since each call goes to the
 * driver. Between GDispBegin() and GDispEnd() the window shows them all
 * at once. GLine(), GRect() and GEllipse() draw whole shapes in one call.
 *
 * $NOTES$
 * The row comes first, then the column, as in the other G functions of
 * xDev.
 *
 * GTWVT opens its window, when it is not open yet, before it draws.
 *
 * GPutPixel() needs a screen driver. Without one it raises error 1901,
 * before the arguments are checked. With a driver, an argument that is
 * missing or not a number raises argument error 1102 and nothing is
 * drawn.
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
 * GGetPixel(), GLine(), GRect(), GEllipse(), GFloodFill(), GMakeColor(), GDrawMode(), GSetClip(), GtIsGraphic(), GtGetScreenWidth(), GtGetScreenHeight()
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
   LOCAL nX

   // the drawing stays right of the text of the checks
   s_Check( 'GPutPixel() gives NIL          ', GPutPixel( 20, 450, nColor ), NIL )

   IF GtIsGraphic()
      s_Check( 'The pixel has the color        ', GGetPixel( 20, 450 ), nColor )
      s_Check( 'The next pixel is not changed  ', GGetPixel( 20, 451 ) == nColor, .F. )

      // only the lowest 24 bits of the color count
      GPutPixel( 30, 450, 0x1FF8040 )
      s_Check( 'Color above 0xFFFFFF is cut    ', GGetPixel( 30, 450 ), 0xFF8040 )
      GPutPixel( 40, 450, -1 )
      s_Check( 'Color -1 is white              ', GGetPixel( 40, 450 ), 0xFFFFFF )

      // a fraction is cut
      GPutPixel( 50.9, 450.9, nColor )
      s_Check( 'Fractions are cut              ', GGetPixel( 50, 450 ), nColor )

      // a short dotted row, pixel by pixel
      FOR nX := 420 TO 520 STEP 4
         GPutPixel( 70, nX, 0xE0C040 )
      NEXT
      s_Check( 'Dotted row: a dot              ', GGetPixel( 70, 520 ), 0xE0C040 )
      s_Check( 'Dotted row: a gap              ', GGetPixel( 70, 521 ) == 0xE0C040, .F. )

      s_Check( 'Outside the screen: no error   ', s_ErrorCode( {|| GPutPixel( -1, -1, nColor ) } ), 0 )
      s_Check( 'Far outside: no error          ', s_ErrorCode( {|| GPutPixel( 100000, 100000, nColor ) } ), 0 )
   ELSE
      s_Check( 'Text driver: nothing to read   ', GGetPixel( 20, 450 ), 0 )
   ENDIF

   s_Check( 'No argument: error 1102        ', s_ErrorCode( {|| GPutPixel() } ), 1102 )
   s_Check( 'No color: error 1102           ', s_ErrorCode( {|| GPutPixel( 0, 0 ) } ), 1102 )
   s_Check( 'Text nY: error 1102            ', s_ErrorCode( {|| GPutPixel( "0", 0, 0 ) } ), 1102 )
   s_Check( 'Logical color: error 1102      ', s_ErrorCode( {|| GPutPixel( 0, 0, .T. ) } ), 1102 )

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
