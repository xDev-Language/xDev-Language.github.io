/*
 * $DOC$
 * $NAME$
 * GWriteAt()
 *
 * $ONELINER$
 * Draw a text at a position in pixels
 *
 * $SYNTAX$
 * GWriteAt( nTop, nLeft, cText, nColor, [nSize], [nWidth] ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the top left corner of the first character in pixels,
 * counted from 0 at the top left corner of the window. They may lie
 * outside the window.
 *
 * `cText`: the text in UTF-8. The drawing stops at the first carriage
 * return or line feed.
 *
 * `nColor`: the color of the characters as `0xRRGGBB`, as GMakeColor()
 * returns it. Only the lowest three bytes are used.
 *
 * `nSize`: the height of a character in pixels. Omitted, NIL or 0 is the
 * height of a cell of the window.
 *
 * `nWidth`: the width of a character in pixels. Omitted, NIL or 0 is half
 * of the height, at least 1 pixel.
 *
 * A number with a fraction is cut to its whole part.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GWriteAt() draws the characters of `cText` one after another. Each
 * character fills a box of `nWidth` by `nSize` pixels, and the next one
 * starts `nWidth` pixels to the right. Only the pixels of the characters
 * get `nColor`. The pixels between them keep what was there, there is no
 * background color.
 *
 * The text is drawn in pixels and not written to the text cells. Row(),
 * Col() and SetColor() stay as they were, and SaveScreen() does not hold
 * the text. Text output later in the same cells can cover it.
 *
 * The parts outside the window and outside the rectangle of GSetClip() are
 * cut off. GDispBegin() and GDispEnd() around many calls show them in one
 * step.
 *
 * - GTGLFW and GTSDL3 draw the characters of their own font of 9 by 18
 *   pixels, the font of the text cells. A box larger than the font takes
 *   the font in whole multiples, centred in the box. A smaller box takes a
 *   smaller copy of it.
 * - GTXWC draws the characters of its own font, stretched or shrunk to the
 *   box.
 * - GTWVT draws with the font of its window, made in the size of the box.
 *   It counts the pixels at a display scale of 100 %.
 * - GTGLFW and GTXWC draw the characters in the mode of GDrawMode(), also
 *   in `GFX_MODE_XOR`. GTWVT and GTSDL3 always draw in the color itself.
 * - A character that the font has no picture for leaves an empty box in
 *   GTGLFW, GTSDL3 and GTXWC.
 * - GTANSI draws nothing.
 *
 * $NOTES$
 * A negative `nSize` or `nWidth` draws nothing in GTGLFW and GTXWC.
 *
 * GWriteAt() needs a screen driver. Without one it raises error 1901
 * before it looks at the arguments. `nTop`, `nLeft` or `nColor` that is
 * missing or not a number, `cText` that is missing or not a string, and
 * `nSize` or `nWidth` that is not a number or NIL raise argument error
 * 1102.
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
 * GMakeColor(), GDrawMode(), GSetClip(), GDispBegin(), DispOutAt(), GtIsGraphic()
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
   LOCAL nRow, nCol, nY, nX, aOld

   // an empty text draws nothing
   s_Check( 'GWriteAt() gives NIL                 ', GWriteAt( 0, 0, "", 0 ), NIL )

   nRow := Row()
   nCol := Col()
   GWriteAt( 0, 0, "", 0, NIL, NIL )
   s_Check( 'The cursor stays                     ', Row() == nRow .AND. Col() == nCol, .T. )

   s_Check( 'No argument: error 1102              ', s_ErrorCode( {|| GWriteAt() } ), 1102 )
   s_Check( 'No text: error 1102                  ', s_ErrorCode( {|| GWriteAt( 0, 0 ) } ), 1102 )
   s_Check( 'Number text: error 1102              ', s_ErrorCode( {|| GWriteAt( 0, 0, 5, 0 ) } ), 1102 )
   s_Check( 'No color: error 1102                 ', s_ErrorCode( {|| GWriteAt( 0, 0, "" ) } ), 1102 )
   s_Check( 'String nTop: error 1102              ', s_ErrorCode( {|| GWriteAt( "0", 0, "", 0 ) } ), 1102 )
   s_Check( 'String nSize: error 1102             ', s_ErrorCode( {|| GWriteAt( 0, 0, "", 0, "8" ) } ), 1102 )
   s_Check( 'Logical nWidth: error 1102           ', s_ErrorCode( {|| GWriteAt( 0, 0, "", 0, 8, .T. ) } ), 1102 )
   s_Check( 'NIL nSize and nWidth are allowed     ', s_ErrorCode( {|| GWriteAt( 0, 0, "", 0, NIL, NIL ) } ), 0 )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )

   IF lGraphic
      // texts in pixels in the lower right part of the window
      nY := GtGetScreenHeight() - 200
      nX := GtGetScreenWidth() - 300

      GWriteAt( nY, nX, "A text in pixels", GMakeColor( 255, 255, 255 ) )
      GWriteAt( nY + 24, nX, "UTF-8: Zażółć gęślą jaźń", GMakeColor( 255, 255, 0 ) )
      GWriteAt( nY + 48, nX, "Large", GMakeColor( 0, 255, 255 ), 36 )
      GWriteAt( nY + 90, nX, "Narrow characters", GMakeColor( 255, 128, 0 ), 18, 6 )
      GWriteAt( nY + 114, nX, "Only this part" + Chr( 10 ) + "and not this", GMakeColor( 128, 255, 128 ) )

      // a text cut by a clip rectangle, the old rectangle given back
      aOld := GGetClip()
      GSetClip( nY + 138, nX, nY + 147, nX + 299 )
      GWriteAt( nY + 138, nX, "Only the upper half is drawn", GMakeColor( 255, 128, 255 ) )
      GSetClip( aOld[ 1 ], aOld[ 2 ], aOld[ 3 ], aOld[ 4 ] )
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
