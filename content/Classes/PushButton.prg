/*
 * $DOC$
 * $NAME$
 * PushButton
 *
 * $ONELINER$
 * Button that starts an action
 *
 * $SYNTAX$
 * PushButton( nRow, nCol, [cCaption] ) --> oPushButton
 *
 * $ARGUMENTS$
 * `nRow, nCol`: the screen position of the button.
 * `cCaption`: the text on the button. The default is an empty text.
 *
 * $RETURNS$
 * A new PushButton object, or NIL when nRow or nCol is not a number.
 *
 * $DESCRIPTION$
 * select() pushes the button: it is drawn as pushed, `sBlock` is evaluated and the button
 * is drawn as released.
 *
 * The `&` in a caption marks the next character as the accelerator key. The `&` itself is
 * not shown.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `bitmap` | Kept for compatibility. The text screen does not use it. |
 * | `bmpXOff` | Kept for compatibility. The text screen does not use it. |
 * | `bmpYOff` | Kept for compatibility. The text screen does not use it. |
 * | `buffer` | .T. while the button is pushed. Read-only. |
 * | `caption` | Text on the button. |
 * | `capXOff` | Kept for compatibility. The text screen does not use it. |
 * | `capYOff` | Kept for compatibility. The text screen does not use it. |
 * | `cargo` | Any value of the program. |
 * | `col` | Screen column of the button. |
 * | `colorSpec` | Four colors: without focus, with focus, pushed, accelerator key. |
 * | `fBlock` | Code block evaluated without arguments when the object receives or loses the input focus. |
 * | `hasFocus` | .T. when the button has the input focus. Read-only. |
 * | `message` | Text that describes the button. The program can show it on a status line. |
 * | `row` | Screen row of the button. |
 * | `sBlock` | Code block evaluated without arguments when the button is pushed. |
 * | `sizeX` | Kept for compatibility. The text screen does not use it. |
 * | `sizeY` | Kept for compatibility. The text screen does not use it. |
 * | `style` | Two characters for the left and right delimiter, eight characters for a box, or an empty text. The default is `<>`. |
 * | `typeOut` | Always .F. Read-only. |
 *
 * $METHODS$
 * | Method | Description |
 * |---|---|
 * | `display() --> self` | Draws the button. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns HTCLIENT on the button or a border constant on its box, otherwise HTNOWHERE. |
 * | `killFocus() --> self` | Takes the input focus away and draws the button. |
 * | `select( [nKey] ) --> self` | Pushes the button. Works only with the input focus. With K_SPACE or a mouse key in nKey it waits until the key is released. |
 * | `setFocus() --> self` | Gives the input focus to the button and hides the cursor. |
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
 * CheckBox, RadioButto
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

   LOCAL oButton := PushButton( 2, 4, "Count" )
   LOCAL nCount := 0
   LOCAL nKey

   oButton:sBlock := {|| nCount++ }

   Scroll()
   DispOutAt( 4, 4, "Enter pushes the button. Esc exits." )
   oButton:setFocus()

   DO WHILE .T.
      DispOutAt( 6, 4, "Pushed: " + LTrim( Str( nCount ) ) )
      nKey := Inkey( 0, INKEY_KEYBOARD )
      IF nKey == K_ESC
         EXIT
      ELSEIF nKey == K_ENTER
         oButton:select()
      ENDIF
   ENDDO

   oButton:killFocus()

   RETURN
