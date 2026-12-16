/*
 * $DOC$
 * $NAME$
 * CheckBox
 *
 * $ONELINER$
 * Two-state box that the user checks or clears
 *
 * $SYNTAX$
 * CheckBox( nRow, nCol, [cCaption] ) --> oCheckBox
 *
 * $ARGUMENTS$
 * `nRow, nCol`: the screen position of the check box.
 * `cCaption`: the text shown to the right of the box. The default is an empty text.
 *
 * $RETURNS$
 * A new CheckBox object, or NIL when nRow or nCol is not a number.
 *
 * $DESCRIPTION$
 * A check box shows a logical value as a mark between two delimiters, for example `[√]`,
 * with a caption next to it.
 *
 * The `&` in a caption marks the next character as the accelerator key. The `&` itself is
 * not shown.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `bitmaps` | Kept for compatibility. The text screen does not use it. |
 * | `buffer` | .T. when the box is checked. Read-only. |
 * | `capCol` | Screen column of the caption. |
 * | `capRow` | Screen row of the caption. |
 * | `caption` | Text that describes the check box. |
 * | `cargo` | Any value of the program. |
 * | `col` | Screen column of the check box. |
 * | `colorSpec` | Four colors: the mark without focus, the mark with focus, the delimiters and the caption, the accelerator key. With focus the whole caption has the fourth color. |
 * | `fBlock` | Code block evaluated without arguments when the object receives or loses the input focus. |
 * | `hasFocus` | .T. when the check box has the input focus. Read-only. |
 * | `message` | Text that describes the check box. The program can show it on a status line. |
 * | `row` | Screen row of the check box. |
 * | `sBlock` | Code block evaluated without arguments when the state changes. |
 * | `style` | Four characters: left delimiter, checked, cleared, right delimiter. The default is `[√ ]`. |
 * | `typeOut` | Always .F. Read-only. |
 *
 * $METHODS$
 * | Method | Description |
 * |---|---|
 * | `display() --> self` | Draws the check box and its caption. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns HTCLIENT on the box, HTCAPTION on the caption, otherwise HTNOWHERE. |
 * | `killFocus() --> self` | Takes the input focus away and draws the check box. |
 * | `select( [lNewState] ) --> self` | Checks the box with .T. and clears it with .F. Without an argument the state changes to the other one. |
 * | `setFocus() --> self` | Gives the input focus to the check box and hides the cursor. |
 *
 * $NOTES$
 * READ edits only Get objects. The program reads the keys and calls the methods of this
 * object, as in the example.
 *
 * A new object takes its colors from SetColor(). `NIL` assigned to `colorSpec` takes them
 * again.
 *
 * $EXAMPLES$
 *
 * $CATEGORY$
 * Classes
 *
 * $HEADER$
 * button.ch for the HT constants
 *
 * $SEEALSO$
 * PushButton, RadioButto, RadioGroup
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

   LOCAL oCheck := CheckBox( 2, 4, "Print a copy" )
   LOCAL nKey

   Scroll()
   DispOutAt( 4, 4, "Space changes the box. Esc exits." )
   oCheck:setFocus()

   DO WHILE .T.
      nKey := Inkey( 0, INKEY_KEYBOARD )
      IF nKey == K_ESC
         EXIT
      ELSEIF nKey == K_SPACE
         oCheck:select()
         DispOutAt( 6, 4, IIF( oCheck:buffer, "Copy: yes", "Copy: no " ) )
      ENDIF
   ENDDO

   oCheck:killFocus()

   RETURN
