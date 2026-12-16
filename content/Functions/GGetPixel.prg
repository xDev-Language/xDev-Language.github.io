/*
 * $DOC$
 * $NAME$
 * GGetPixel()
 *
 * $ONELINER$
 * Return the color of one pixel of the screen
 *
 * $SYNTAX$
 * GGetPixel( nY, nX ) --> nColor
 *
 * $ARGUMENTS$
 * `nY`: the row of the pixel, counted from 0 at the top of the screen.
 *
 * `nX`: the column of the pixel, counted from 0 at the left side of the
 * screen.
 *
 * Both arguments are required. A number with a fraction is cut to its
 * whole part.
 *
 * $RETURNS$
 * The color of the pixel as `0xRRGGBB`, red in the highest byte, from 0
 * to 0xFFFFFF. The same form takes GPutPixel() and returns GMakeColor().
 * 0 for a pixel outside the screen and in a driver without pixels.
 *
 * $DESCRIPTION$
 * GGetPixel() reads one pixel of the drawing surface of the screen, which
 * GtGetScreenWidth() and GtGetScreenHeight() measure. The surface holds
 * both the text and the graphics, so the result is the color that is
 * really on the screen at that place: the color of a character, of its
 * background, or of a drawing over it.
 *
 * Text written before the call is drawn first, so a character that is
 * still waiting to be shown counts already. The area set by GSetClip()
 * does not limit the reading.
 *
 * What the drivers do:
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW return the color of the pixel.
 * - GTWVT counts the pixels at a display scale of 100 %. With a larger
 *   scale one pixel covers several pixels of the monitor, and GGetPixel()
 *   returns the color of the top left one of them.
 * - GTSDL3 reads the pixel back from its renderer at every call, which is
 *   slower than in the other drivers.
 * - GTANSI has no pixels and always returns 0.
 *
 * The result 0 is also black, so it does not tell a pixel outside the
 * screen from a black one. GtIsGraphic() tells whether the driver has
 * pixels at all.
 *
 * $NOTES$
 * The color has red in the highest byte, as in SetColorExt(). The colors
 * of GtGetPalette() have the bytes in the reverse order.
 *
 * GTWVT opens its window, when it is not open yet, before it reads.
 *
 * GGetPixel() needs a screen driver. Without one it raises error 1901,
 * before the arguments are checked. With a driver, an argument that is
 * missing or not a number raises argument error 1102.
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
 * GPutPixel(), GFloodFill(), GLine(), GRect(), GEllipse(), GMakeColor(), GtIsGraphic(), GtGetScreenWidth(), GtGetScreenHeight(), GtGetPalette()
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

   s_Check( 'The result is a number         ', ValType( GGetPixel( 0, 0 ) ), "N" )
   s_Check( 'Above the screen: 0            ', GGetPixel( -1, 0 ), 0 )
   s_Check( 'Left of the screen: 0          ', GGetPixel( 0, -1 ), 0 )
   s_Check( 'Far right of the screen: 0     ', GGetPixel( 0, 100000 ), 0 )

   IF GtIsGraphic()
      // the drawing stays right of the text of the checks
      GPutPixel( 20, 450, nColor )
      s_Check( 'GPutPixel() color read back    ', GGetPixel( 20, 450 ), nColor )

      GRect( 30, 420, 50, 460, 0xFF8040, .T. )
      s_Check( 'GRect() color read back        ', GGetPixel( 40, 440 ), 0xFF8040 )

      // a fraction is cut
      s_Check( 'Fractions are cut              ', GGetPixel( 20.9, 450.9 ), nColor )

      // the color stays within 24 bits
      s_Check( 'The color fits in 0xFFFFFF     ', GGetPixel( 0, 0 ) <= 0xFFFFFF, .T. )
   ELSE
      s_Check( 'Text driver: always 0          ', GGetPixel( 0, 0 ), 0 )
   ENDIF

   s_Check( 'No argument: error 1102        ', s_ErrorCode( {|| GGetPixel() } ), 1102 )
   s_Check( 'No nX: error 1102              ', s_ErrorCode( {|| GGetPixel( 0 ) } ), 1102 )
   s_Check( 'Text nY: error 1102            ', s_ErrorCode( {|| GGetPixel( "0", 0 ) } ), 1102 )
   s_Check( 'NIL nX: error 1102             ', s_ErrorCode( {|| GGetPixel( 0, NIL ) } ), 1102 )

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
