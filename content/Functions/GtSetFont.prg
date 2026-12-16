/*
 * $DOC$
 * $NAME$
 * GtSetFont()
 *
 * $ONELINER$
 * Set the font of the screen and the size of its cell
 *
 * $SYNTAX$
 * GtSetFont( [cName], [nHeight], [nWidth] ) --> NIL
 *
 * $ARGUMENTS$
 * `cName`: the name of a font of fixed width that the system has. Without
 * it, or with an empty string, the font stays.
 *
 * `nHeight`: the height of a cell in pixels. Without it, or with 0, the
 * height stays.
 *
 * `nWidth`: the width of a cell in pixels. Without it, or with 0, the
 * width stays.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetFont() changes the font of the whole screen. Every cell has the
 * same font and the same size, so the window changes its size with the
 * cells and keeps its rows and columns.
 *
 * Each argument can be given alone: `GtSetFont( NIL, 24 )` makes the
 * current font larger, `GtSetFont( cName )` changes the font and keeps
 * its size.
 *
 * GtGetFontSize() and GtGetFontWidth() return the cell the driver made.
 * It can differ from the one asked for, because a font does not have
 * every size.
 *
 * - GTWVT and GTXWC change the font.
 * - GTSDL3 and GTGLFW have one font of 9 by 18 pixels and keep it.
 * - GTANSI keeps the font of the terminal.
 *
 * $NOTES$
 * When the system does not have the font, GTXWC keeps the old one. In GTWVT
 * Windows chooses another font of fixed width, and GtGetFontName() still
 * returns the name that was given.
 *
 * On a scaled display GTWVT takes `nHeight` and `nWidth` as logical
 * pixels.
 *
 * GtSetFont() needs a screen driver. Without one it raises an error.
 * `cName` that is not a string, and `nHeight` or `nWidth` that is not
 * a number, raise an argument error.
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
 * GtGetFontName(), GtGetFontSize(), GtGetFontWidth(), GtIsGraphic(), Fonts
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   ? "Cell:", GtGetFontWidth(), "by", GtGetFontSize()
   ? "Press a key for a larger font."
   Inkey( 0 )

   GtSetFont( NIL, 28 )

   ? "Cell:", GtGetFontWidth(), "by", GtGetFontSize()
   Inkey( 0 )

RETURN
