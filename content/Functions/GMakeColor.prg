/*
 * $DOC$
 * $NAME$
 * GMakeColor()
 *
 * $ONELINER$
 * Make a color for drawing in pixels from red, green and blue
 *
 * $SYNTAX$
 * GMakeColor( nRed, nGreen, nBlue ) --> nColor
 *
 * $ARGUMENTS$
 * `nRed`, `nGreen`, `nBlue`: the parts of the color, from 0 to 255 each.
 * A value below 0 is taken as 0, a value above 255 as 255. A number with
 * a fraction is cut to its whole part.
 *
 * $RETURNS$
 * The color as `0xRRGGBB`: red in the third byte, green in the second
 * byte and blue in the lowest byte. This is
 * `nRed * 65536 + nGreen * 256 + nBlue`.
 *
 * GTANSI returns 0 for every color.
 *
 * $DESCRIPTION$
 * GMakeColor() builds the color that GWriteAt() and the other drawing
 * functions in pixels take: GPutPixel(), GLine(), GRect(), GEllipse()
 * and GFloodFill(). GGetPixel() returns a color in the same form.
 *
 * The color is a value of its own and not a number of the palette of
 * SetColor().
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW return `0xRRGGBB`.
 * - GTANSI has no pixels and returns 0.
 *
 * $NOTES$
 * The bytes are in the order of SetColorExt(), `0xRRGGBB`, and in the
 * reverse order of GtSetPalette(), which takes `0x00BBGGRR`. Pure red is
 * `GMakeColor( 255, 0, 0 )`, which is `0xFF0000`.
 *
 * The drawing functions use only the lowest three bytes of a color. A
 * number written by hand, for example `0x00FF00`, works the same as
 * `GMakeColor( 0, 255, 0 )`.
 *
 * GMakeColor() needs a screen driver. Without one it raises error 1901
 * before it looks at the arguments. An argument that is missing or not a
 * number raises argument error 1102.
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
 * GWriteAt(), GDrawMode(), GLine(), GRect(), GPutPixel(), GGetPixel(), SetColorExt(), GtSetPalette(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lGraphic := GtIsGraphic()
   LOCAL nY, nX

   s_Check( 'GMakeColor() gives a number          ', ValType( GMakeColor( 1, 2, 3 ) ), "N" )

   IF lGraphic
      s_Check( 'Pure red                             ', GMakeColor( 255, 0, 0 ), 0xFF0000 )
      s_Check( 'Pure green                           ', GMakeColor( 0, 255, 0 ), 0x00FF00 )
      s_Check( 'Pure blue                            ', GMakeColor( 0, 0, 255 ), 0x0000FF )
      s_Check( 'Bytes in the order red, green, blue  ', GMakeColor( 0x12, 0x34, 0x56 ), 0x123456 )
      s_Check( 'The same as the sum                  ', GMakeColor( 1, 2, 3 ), 1 * 65536 + 2 * 256 + 3 )
      s_Check( 'Values are held in 0 to 255          ', GMakeColor( 300, -5, 128 ), 0xFF0080 )
      s_Check( 'A fraction is cut                    ', GMakeColor( 10.9, 0, 0 ), 0x0A0000 )
   ELSE
      // a text driver has no pixels
      s_Check( 'A text driver gives 0                ', GMakeColor( 255, 255, 255 ), 0 )
   ENDIF

   s_Check( 'No argument: error 1102              ', s_ErrorCode( {|| GMakeColor() } ), 1102 )
   s_Check( 'No blue: error 1102                  ', s_ErrorCode( {|| GMakeColor( 1, 2 ) } ), 1102 )
   s_Check( 'NIL blue: error 1102                 ', s_ErrorCode( {|| GMakeColor( 1, 2, NIL ) } ), 1102 )
   s_Check( 'String red: error 1102               ', s_ErrorCode( {|| GMakeColor( "1", 2, 3 ) } ), 1102 )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )

   IF lGraphic
      // three words in their own colors, in the lower part of the window
      nY := GtGetScreenHeight() - 80
      nX := 20
      GWriteAt( nY, nX, "Red", GMakeColor( 255, 0, 0 ) )
      GWriteAt( nY, nX + 60, "Green", GMakeColor( 0, 255, 0 ) )
      GWriteAt( nY, nX + 140, "Blue", GMakeColor( 64, 128, 255 ) )
   ENDIF

   Inkey( 10 )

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
