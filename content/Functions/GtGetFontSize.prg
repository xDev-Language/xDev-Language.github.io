/*
 * $DOC$
 * $NAME$
 * GtGetFontSize()
 *
 * $ONELINER$
 * Return the height of a cell of the screen in pixels
 *
 * $SYNTAX$
 * GtGetFontSize() --> nHeight
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The height of one cell in pixels. 0 in a text terminal.
 *
 * $DESCRIPTION$
 * The size of the font of the screen is the height of its cell.
 * GtGetFontSize() returns this height and GtGetFontWidth() the width of
 * the cell.
 *
 * The height of the window in pixels is `GtGetFontSize() * ( MaxRow() + 1 )`.
 *
 * - GTWVT and GTXWC return the cell of the current font, which GtSetFont()
 *   changes.
 * - GTSDL3 and GTGLFW have one font and return 18.
 * - GTANSI returns 0: the terminal has the font, not the program.
 *
 * $NOTES$
 * On a scaled display GTWVT returns logical pixels, as for every other
 * value in pixels.
 *
 * GtGetFontSize() needs a screen driver. Without one it raises an error.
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
 * GtGetFontWidth(), GtSetFont(), GtIsGraphic(), GtSetGlyph()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   ? "Cell height:", GtGetFontSize()
   ? "Cell width: ", GtGetFontWidth()
   ? "Window height in pixels:", GtGetFontSize() * ( MaxRow() + 1 )

   Inkey( 0 )

RETURN
