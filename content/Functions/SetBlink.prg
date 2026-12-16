/*
 * $DOC$
 * $NAME$
 * SetBlink()
 *
 * $ONELINER$
 * Return and optionally change what `*` in a color means
 *
 * $SYNTAX$
 * SetBlink( [lToggle] ) --> lCurrentSetting
 *
 * $ARGUMENTS$
 * `lToggle`: `.T.`: `*` makes the text blink. `.F.`: `*` makes the
 * background bright. Without it the setting stays.
 *
 * $RETURNS$
 * The setting from before the call.
 *
 * $DESCRIPTION$
 * A color such as `"W+/B*"` has `*` after the background. SetBlink()
 * decides what it does:
 *
 * - `.T.`: the text blinks and the background has its normal color, blue
 *   in the example,
 * - `.F.`: nothing blinks and the background is the bright color, light
 *   blue in the example.
 *
 * With `.F.` the background has all 16 colors, like the foreground.
 *
 * A change draws the whole screen again, so the cells written before
 * follow the new setting as well.
 *
 * The drivers differ:
 *
 * - GTANSI follows the setting: the terminal makes the text blink.
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW never blink. They always show `*` as
 *   a bright background.
 *
 * $NOTES$
 * The setting is `.T.` when the program starts.
 *
 * With the windows of WOpen() open, SetBlink() works on the whole screen,
 * and the setting stays after the last window closes.
 *
 * An argument that is not a logical value changes nothing.
 *
 * SetBlink() needs a screen driver. Without one it raises an error.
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
 * SetColor(), ColorToN(), NToColor()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := SetBlink( .F. )

   Scroll()

   DispOutAt( 2, 10, " W+/B  ", "W+/B" )
   DispOutAt( 3, 10, " W+/B* ", "W+/B*" )
   DispOutAt( 5, 10, "SetBlink() was " + IIF( lOld, ".T.", ".F." ) )

   Inkey( 0 )

   SetBlink( lOld )

RETURN
