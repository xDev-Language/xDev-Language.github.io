/*
 * $DOC$
 * $NAME$
 * RadioButto
 *
 * $ONELINER$
 * One choice of a radio group
 *
 * $SYNTAX$
 * RadioButto( nRow, nCol, [cCaption] ) --> oRadioButto
 *
 * $ARGUMENTS$
 * `nRow, nCol`: the screen position of the radio button.
 * `cCaption`: the text shown to the right of the button. The default is an empty text.
 *
 * $RETURNS$
 * A new RadioButto object, or NIL when nRow or nCol is not a number.
 *
 * $DESCRIPTION$
 * A radio button is selected or not, for example `(*)` or `( )`. Add radio buttons to a
 * RadioGroup object, which keeps one of them selected.
 *
 * The `&` in a caption marks the next character as the accelerator key. The `&` itself is
 * not shown.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `bitmaps` | Kept for compatibility. The text screen does not use it. |
 * | `buffer` | .T. when the radio button is selected. Read-only. |
 * | `caption` | Text that describes the radio button. |
 * | `capCol` | Screen column of the caption. |
 * | `capRow` | Screen row of the caption. |
 * | `cargo` | Any value of the program. |
 * | `col` | Screen column of the radio button. |
 * | `colorSpec` | Seven colors: not selected, selected, not selected with focus, selected with focus, caption, accelerator key, accelerator key with focus. |
 * | `fBlock` | Code block evaluated without arguments when the object receives or loses the input focus. |
 * | `hasFocus` | .T. when the radio button has the input focus. Read-only. |
 * | `row` | Screen row of the radio button. |
 * | `sBlock` | Code block evaluated without arguments when the state changes. |
 * | `style` | Four characters: left delimiter, selected, not selected, right delimiter. The default is `(* )`. |
 *
 * $METHODS$
 * | Method | Description |
 * |---|---|
 * | `display() --> self` | Draws the radio button and its caption. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns HTCLIENT on the button, HTCAPTION on the caption, otherwise HTNOWHERE. |
 * | `isAccel( nKey ) --> lAccel` | Returns .T. when nKey is the accelerator key of the caption, in upper or lower case. |
 * | `killFocus() --> self` | Takes the input focus away and draws the radio button. |
 * | `select( [lNewState] ) --> self` | Selects the radio button with .T. and clears it with .F. Without an argument the state changes to the other one. Call display() to show the change. |
 * | `setFocus() --> self` | Gives the input focus to the radio button and draws it. |
 *
 * $NOTES$
 * A radio button belongs to one group. Remove it with delItem() before adding it to
 * another one.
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
 * RadioGroup, CheckBox
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL oButton := RadioButto( 2, 4, "Portrait" )

   Scroll()
   oButton:display()
   DispOutAt( 4, 4, "Press a key to select the button." )
   Inkey( 0 )

   oButton:select( .T. )
   oButton:display()
   DispOutAt( 4, 4, "Selected. Press a key to exit.   " )
   Inkey( 0 )

   RETURN
