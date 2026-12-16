/*
 * $DOC$
 * $NAME$
 * GFloodFill()
 *
 * $ONELINER$
 * Fill the area of one color around a pixel
 *
 * $SYNTAX$
 * GFloodFill( nY, nX, nColor ) --> NIL
 *
 * $ARGUMENTS$
 * `nY`, `nX`: the row (y) and the column (x) of the pixel where the fill
 * starts, in pixels, counted from 0 at the top left corner of the screen.
 *
 * `nColor`: the new color as `0xRRGGBB`, red in the highest byte, as
 * GMakeColor() returns it. Only the lowest 24 bits are used. It is not an
 * index of the palette of SetColor().
 *
 * All three arguments are required. A number with a fraction is cut to
 * its whole part.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GFloodFill() reads the color of the start pixel and gives `nColor` to
 * every pixel of exactly that color that can be reached from it step by
 * step to the left, right, up or down. It does not step diagonally, so a
 * border of pixels that touch only at their corners, like a slanted line
 * of GLine(), still holds the fill. A pixel of any other color is a
 * border, also a pixel that differs only a little.
 *
 * The fill stays inside the screen and inside the area set by
 * GSetClip(). A start pixel outside them fills nothing. When the start
 * pixel already has `nColor`, nothing changes. None of these cases
 * raises an error.
 *
 * The screen holds both the text and the graphics, so the characters on
 * the screen are borders too, and the background of the text cells can be
 * filled. The cells are not changed in the screen buffer.
 *
 * The fill is drawn on the same surface as the text. It stays when the
 * window is covered and shown again. When the program later writes a
 * cell with another character or another color, the driver draws that
 * cell again and covers the fill in it. A cell that gets the same
 * character and color as before is not drawn again, so the fill stays
 * there, also after CLS on a screen that is already empty. GtSetPalette()
 * draws all cells again and covers the whole drawing. A new screen size,
 * for example from SetMode(), starts an empty surface.
 *
 * What the drivers do:
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW fill the area. Text written before
 *   the call is shown first, so its pixels count.
 * - GTWVT gets the start pixel at a display scale of 100 %, but fills in
 *   the pixels of the monitor. With a larger scale the result is the
 *   same for areas drawn with the G functions. Smoothed edges of the
 *   characters can stop the fill a pixel earlier or later.
 * - GTSDL3 reads the whole screen back from its renderer and draws it
 *   again, which is slower than in the other drivers.
 * - GTXWC and GTGLFW know the XOR mode of GDrawMode(). In it the area gets
 *   the color of the start pixel XOR `nColor`. `nColor` 0 then changes
 *   nothing. GTWVT and GTSDL3 always fill in the SOLID mode.
 * - GTANSI has no pixels. It fills nothing and raises no error.
 *
 * $NOTES$
 * The usual way is to draw a closed outline with GRect() or GEllipse() in
 * one color and to start the fill inside it in another color. A gap of
 * one pixel in a horizontal or vertical border lets the fill out.
 *
 * GTWVT opens its window, when it is not open yet, before it draws.
 *
 * GFloodFill() needs a screen driver. Without one it raises error 1901,
 * before the arguments are checked. With a driver, an argument that is
 * missing or not a number raises argument error 1102 and nothing is
 * filled.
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
 * GRect(), GEllipse(), GLine(), GPutPixel(), GGetPixel(), GMakeColor(), GSetClip(), GtIsGraphic(), GtGetScreenWidth(), GtGetScreenHeight()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nBorder := 0xE0C040
   LOCAL nFill   := 0x2080C0
   LOCAL nOther  := 0xC04020

   IF GtIsGraphic()
      // a closed outline right of the text of the checks
      GRect( 100, 420, 140, 480, nBorder )
   ENDIF

   s_Check( 'GFloodFill() gives NIL         ', GFloodFill( 120, 450, nFill ), NIL )

   IF GtIsGraphic()
      s_Check( 'The start pixel is filled      ', GGetPixel( 120, 450 ), nFill )
      s_Check( 'The inner corner is filled     ', GGetPixel( 101, 421 ), nFill )
      s_Check( 'The border keeps its color     ', GGetPixel( 100, 420 ), nBorder )
      s_Check( 'Above the border: not filled   ', GGetPixel( 99, 450 ) == nFill, .F. )
      s_Check( 'Below the border: not filled   ', GGetPixel( 141, 450 ) == nFill, .F. )

      // the same color again changes nothing
      GFloodFill( 120, 450, nFill )
      s_Check( 'Same color: still filled       ', GGetPixel( 130, 470 ), nFill )

      // the filled area is now one color, it can be filled again
      GFloodFill( 101, 421, nOther )
      s_Check( 'Filled again: the middle       ', GGetPixel( 120, 450 ), nOther )
      s_Check( 'Filled again: the border stays ', GGetPixel( 140, 480 ), nBorder )

      s_Check( 'Start outside: no error        ', s_ErrorCode( {|| GFloodFill( -5, -5, nFill ) } ), 0 )
   ELSE
      s_Check( 'Text driver: nothing to read   ', GGetPixel( 120, 450 ), 0 )
   ENDIF

   s_Check( 'No argument: error 1102        ', s_ErrorCode( {|| GFloodFill() } ), 1102 )
   s_Check( 'No color: error 1102           ', s_ErrorCode( {|| GFloodFill( 0, 0 ) } ), 1102 )
   s_Check( 'Text nX: error 1102            ', s_ErrorCode( {|| GFloodFill( 0, "0", 0 ) } ), 1102 )
   s_Check( 'NIL color: error 1102          ', s_ErrorCode( {|| GFloodFill( 0, 0, NIL ) } ), 1102 )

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
