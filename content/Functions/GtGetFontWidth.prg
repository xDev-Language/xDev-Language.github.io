/*
 * $DOC$
 * $NAME$
 * GtGetFontWidth()
 *
 * $ONELINER$
 * Return the width of a cell of the screen in pixels
 *
 * $SYNTAX$
 * GtGetFontWidth() --> nWidth
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The width of one cell in pixels. 0 in a text terminal.
 *
 * $DESCRIPTION$
 * Every cell of the screen has the same size: the font of the screen has
 * a fixed width. GtGetFontWidth() returns the width of a cell and
 * GtGetFontSize() its height.
 *
 * The width of the window in pixels is `GtGetFontWidth() * ( MaxCol() + 1 )`.
 *
 * - GTWVT and GTXWC return the cell of the current font, which GtSetFont()
 *   changes.
 * - GTSDL3 and GTGLFW have one font and return 9.
 * - GTANSI returns 0: the terminal has the font, not the program.
 *
 * $NOTES$
 * On a scaled display GTWVT returns logical pixels, as for every other
 * value in pixels.
 *
 * GtGetFontWidth() needs a screen driver. Without one it raises an error.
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
 * GtGetFontSize(), GtSetFont(), GtIsGraphic(), GtSetGlyph()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   ? "Cell width: ", GtGetFontWidth()
   ? "Cell height:", GtGetFontSize()
   ? "Window width in pixels:", GtGetFontWidth() * ( MaxCol() + 1 )

   Inkey( 0 )

RETURN
