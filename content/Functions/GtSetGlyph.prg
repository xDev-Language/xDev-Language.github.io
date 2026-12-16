/*
 * $DOC$
 * $NAME$
 * GtSetGlyph()
 *
 * $ONELINER$
 * Draw a picture in place of a character
 *
 * $SYNTAX$
 * GtSetGlyph( nChar, [nWidth], [nHeight], [cPicture] ) --> lDrawn
 *
 * $ARGUMENTS$
 * `nChar`: the Unicode code of the character, from 1 to 0xFFFF.
 *
 * `nWidth`: the width of the picture in pixels, from 1 to 64.
 *
 * `nHeight`: the height of the picture in pixels, from 1 to 64.
 *
 * `cPicture`: the pixels of the picture, row by row, `nWidth * nHeight`
 * characters. A dot or a space is a pixel of the background, any other
 * character is a pixel of the ink. Without `cPicture` the character goes
 * back to its font.
 *
 * $RETURNS$
 * `.T.` when the screen driver draws the picture. `.F.` when the driver
 * draws no pictures, as in a text terminal, or when an argument is out of
 * its range.
 *
 * $DESCRIPTION$
 * GtSetGlyph() gives one character a picture of its own. From then on
 * every cell of the screen that holds this character shows the picture,
 * and the cells that hold it already are drawn again. The character is
 * written as any other one: DispOutAt(), `?` and the other functions of
 * the screen work as before.
 *
 * The ink has the foreground color of the cell and the rest has its
 * background color, so one picture can be shown in many colors.
 *
 * The picture is stretched over the whole cell. A picture of the size of
 * the cell, GtGetFontWidth() by GtGetFontSize() pixels, is drawn as it is.
 * A picture of another size gets smooth edges.
 *
 * A picture wider than one cell is cut into parts, and each part is the
 * picture of its own character.
 *
 * $NOTES$
 * The characters from 0xE000 to 0xF8FF are the private area of Unicode.
 * No font has them, so they are a good choice for pictures.
 *
 * Calling GtSetGlyph() again for the same character replaces its picture.
 *
 * When the result is `.F.`, write an ordinary text in place of the
 * picture.
 *
 * GtSetGlyph() needs a screen driver. Without one it raises an error.
 * `nChar` that is not a number raises an argument error, and so does
 * `cPicture` without `nWidth` and `nHeight`.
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
 * GtIsGraphic(), GtGetFontWidth(), GtGetFontSize(), DispOutAt(), Chr()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // "F" over "5" in one cell, 10 by 20 pixels
   LOCAL cPicture := ;
      ".........." + ;
      "..######.." + ;
      "..##......" + ;
      "..##......" + ;
      "..#####..." + ;
      "..##......" + ;
      "..##......" + ;
      "..##......" + ;
      "..##......" + ;
      ".........." + ;
      ".........." + ;
      "..######.." + ;
      "..##......" + ;
      "..#####..." + ;
      "......##.." + ;
      "......##.." + ;
      "......##.." + ;
      "..##..##.." + ;
      "...####..." + ;
      ".........."

   IF GtSetGlyph( 0xE100, 10, 20, cPicture )
      DispOutAt( 0, 0, Chr( 0xE100 ) + "Copy", "N/BG" )
   ELSE
      DispOutAt( 0, 0, "F5 Copy", "N/BG" )
   ENDIF

   Inkey( 0 )

RETURN
