/*
 * $DOC$
 * $NAME$
 * SetColor()
 *
 * $ONELINER$
 * Return the current colors and optionally set new colors
 *
 * $SYNTAX$
 * SetColor( [cColorString] ) --> cColorString
 *
 * $ARGUMENTS$
 * `cColorString`: the new colors, as `"foreground/background"` values
 * with commas between them. An empty string sets the default colors
 * `"W/N,N/W,N/N,N/N,N/W"`. Without it the colors stay.
 *
 * $RETURNS$
 * The colors from before the call, as a color string.
 *
 * $DESCRIPTION$
 * The color string holds the colors in this order:
 *
 * - standard: the output of `?`, DispOut(), DispOutAt() and the rest of
 *   the screen functions,
 * - enhanced: the field being edited and the chosen item of a menu,
 * - border: not used,
 * - background: not used,
 * - unselected: the fields that are not being edited.
 *
 * The border and the background colors are kept and returned, and
 * `ColorSelect( 2 )` and `ColorSelect( 3 )` choose them for the output,
 * but the screen itself draws nothing in them. The edge of a window
 * outside its cells, as in a maximized window, has the background of the
 * standard color, not the border color.
 *
 * A color is one of these letters, for the foreground and, after `/`, for
 * the background:
 *
 * | Letter | Color | Letter | Color |
 * |---|---|---|---|
 * | `N` | black | `R` | red |
 * | `B` | blue | `RB` | magenta |
 * | `G` | green | `GR` | brown |
 * | `BG` | cyan | `W` | white |
 *
 * `+` makes the foreground bright: `GR+` is yellow, `W+` is bright white.
 * `*` makes the background bright, or the text blinking when SetBlink()
 * is on. `I` is the inverse, black on white, and `X` is blank, black on
 * black. A number from 0 to 15 can stand in place of the letters.
 *
 * A color that is left out keeps its old value: `",W+/R"` changes only
 * the enhanced color. A new enhanced color is also the unselected one,
 * unless the string gives the unselected color itself.
 *
 * $NOTES$
 * The result always has the same form: `+` after the foreground and `*`
 * after the background, as in `"W+/B*"`.
 *
 * A string with a character that is no part of a color changes nothing.
 *
 * SetColor() with a color string goes back to the standard color after
 * ColorSelect() and ends the 24-bit colors of SetColorExt().
 *
 * SetColor() needs a screen driver. Without one it raises an error.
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
 * ColorSelect(), SetColorExt(), SetBlink(), ColorToN(), NToColor(), DispOutAt()
 *
 * $DOCEND$
 */

#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lQuit := .F.
   LOCAL cOld
   LOCAL nKey

   cOld := SetColor( "N/W" )
   Scroll()

   ? "The colors before:", cOld
   ? "The colors now:   ", SetColor()

   SetColor( "W+/B" )
   ? "Bright white on blue"

   SetColor( "GR+/R" )
   ? "Yellow on red"

   SetColor( "N/W" )
   ? "Press Esc."

   DO WHILE ! lQuit

      nKey := Inkey( 1, INKEY_ALL + INKEY_EXT )

      SWITCH nKey

         CASE K_ESC
            lQuit := .T.
            EXIT

         CASE K_CLOSE
            lQuit := .T.
            EXIT

      ENDSWITCH

   ENDDO

   SetColor( cOld )

RETURN
