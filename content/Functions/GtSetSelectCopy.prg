/*
 * $DOC$
 * $NAME$
 * GtSetSelectCopy()
 *
 * $ONELINER$
 * Let the user copy a part of the window with the mouse
 *
 * $SYNTAX$
 * GtSetSelectCopy( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` switches the copy with the mouse on, `.F.` switches it off.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * With the copy on, the user drags the mouse with the left button over the
 * window. The driver marks the characters of the screen and puts them into
 * the clipboard when the button is released. The program does not get
 * these events of the mouse.
 *
 * The drivers differ in the keys:
 *
 * - GTWVT, GTSDL3 and GTGLFW mark while Shift is held. A click without
 *   Shift goes to the program as usual. On Windows the menu of the window
 *   also has an item to mark a part of the window, grayed while the copy
 *   is off.
 * - GTXWC marks with the left button alone and pastes the clipboard as
 *   keys with the middle button. The program then gets no event of these
 *   two buttons. Ctrl+Shift+C copies the marked text again and
 *   Ctrl+Shift+V pastes the clipboard.
 *
 * Switching the copy off ends a marking that has started.
 *
 * $NOTES$
 * The copy is off when the program starts.
 *
 * GtSetSelectCopy() needs a screen driver. Without one it raises an
 * error. `lOn` that is not a logical value raises an argument error.
 *
 * A driver of a text terminal leaves the marking to the terminal.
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
 * GtIsSelectCopy(), GtGetClipboard(), GtSetClipboard()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   GtSetSelectCopy( .T. )

   ? "Drag the mouse over this text, with Shift on Windows."
   ? "The marked text goes to the clipboard."
   ? "Press a key."
   Inkey( 0 )

   ? "Clipboard: " + GtGetClipboard()
   Inkey( 0 )

RETURN
