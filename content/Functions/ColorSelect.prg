/*
 * $DOC$
 * $NAME$
 * ColorSelect()
 *
 * $ONELINER$
 * Choose which color of SetColor() the output uses
 *
 * $SYNTAX$
 * ColorSelect( nColorIndex ) --> NIL
 *
 * $ARGUMENTS$
 * `nColorIndex`: the position of the color in the color string of
 * SetColor(), counted from 0:
 *
 * | Index | Color |
 * |---|---|
 * | 0 | standard |
 * | 1 | enhanced |
 * | 2 | border |
 * | 3 | background |
 * | 4 | unselected |
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * The color string of SetColor() holds several colors, and the output of
 * `?`, DispOut(), DispOutAt() and the other screen functions uses one of
 * them. After SetColor() it is the standard color. ColorSelect() changes
 * it to another color of the same string, without changing the string.
 *
 * The choice stays until the next ColorSelect(). SetColor() with a color
 * string goes back to the standard color.
 *
 * A color string can hold up to 16 colors, so an index up to 15 works
 * when the string has that many colors.
 *
 * $NOTES$
 * An index that the color string does not have changes nothing, and so
 * does an argument that is not a number or is less than 0.
 *
 * While the 24-bit colors of SetColorExt() are set, the output uses them
 * and not the chosen color.
 *
 * ColorSelect() needs a screen driver. Without one it raises an error.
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
 * SetColor(), SetColorExt(), DispOutAt()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   SetColor( "W/N,N/W,W+/R,GR+/B,W+/G" )
   Scroll()

   ? "0: the standard color"

   ColorSelect( 1 )
   ? "1: the enhanced color"

   ColorSelect( 2 )
   ? "2: the border color"

   ColorSelect( 3 )
   ? "3: the background color"

   ColorSelect( 4 )
   ? "4: the unselected color"

   ColorSelect( 0 )
   ? "0: the standard color again"

   Inkey( 0 )

RETURN
