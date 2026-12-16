/*
 * $DOC$
 * $NAME$
 * RadioGroup
 *
 * $ONELINER$
 * Group of radio buttons with one selected
 *
 * $SYNTAX$
 * RadioGroup( nTop, nLeft, nBottom, nRight ) --> oRadioGroup
 *
 * $ARGUMENTS$
 * `nTop, nLeft, nBottom, nRight`: the screen area of the group.
 *
 * $RETURNS$
 * A new RadioGroup object without radio buttons, or NIL when a coordinate is not a number.
 *
 * $DESCRIPTION$
 * A radio group draws a box with a caption around its RadioButto objects. Selecting one of
 * them clears the previous one.
 *
 * The `&` in a caption marks the next character as the accelerator key. The `&` itself is
 * not shown.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `bottom` | Bottom screen row. |
 * | `buffer` | Number of the selected radio button, 0 when none is selected. |
 * | `capCol` | Screen column of the caption. |
 * | `capRow` | Screen row of the caption. |
 * | `caption` | Text that describes the group. |
 * | `cargo` | Any value of the program. |
 * | `coldBox` | Box drawn without the input focus: 8 or 9 characters, or an empty text for no box. The default is a single line. |
 * | `colorSpec` | Three colors: border, caption, accelerator key. |
 * | `fBlock` | Code block evaluated without arguments when the object receives or loses the input focus. |
 * | `hasFocus` | .T. when the group has the input focus. Read-only. |
 * | `hotBox` | Box drawn with the input focus. The default is a double line. |
 * | `itemCount` | Number of radio buttons. A smaller number removes the last ones. |
 * | `left` | Left screen column. |
 * | `message` | Text that describes the group. The program can show it on a status line. |
 * | `right` | Right screen column. |
 * | `top` | Top screen row. |
 * | `typeOut` | .T. when the group has no radio buttons or none is selected. |
 *
 * $METHODS$
 * **Radio buttons**
 *
 * | Method | Description |
 * |---|---|
 * | `addItem( oRadioButto ) --> self` | Adds a radio button at the end. |
 * | `delItem( nPosition ) --> self` | Removes a radio button. |
 * | `getItem( nPosition ) --> oRadioButto` | Returns a radio button, or NIL when there is no such one. |
 * | `insItem( nPosition, oRadioButto ) --> self` | Inserts a radio button before an existing one. |
 * | `setColor( [cColorSpec] ) --> self` | Sets the colors of all radio buttons. |
 * | `setStyle( [cStyle] ) --> self` | Sets the style of all radio buttons. |
 *
 * **Display and selection**
 *
 * | Method | Description |
 * |---|---|
 * | `display() --> self` | Draws the group and its radio buttons. |
 * | `getAccel( nKey ) --> nPosition` | Returns the radio button whose accelerator key is nKey, or 0. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns the number of the radio button under the mouse, or HTCAPTION, HTCLIENT or a border constant, otherwise HTNOWHERE. |
 * | `killFocus() --> self` | Takes the input focus away and draws the group. |
 * | `nextItem() --> self` | Selects the next radio button, after the last one the first. Works only with the input focus. |
 * | `prevItem() --> self` | Selects the previous radio button, before the first one the last. Works only with the input focus. |
 * | `select( nPosition ) --> self` | Selects a radio button. |
 * | `setFocus() --> self` | Gives the input focus to the group and hides the cursor. |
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
 * RadioButto, ListBox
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

   LOCAL oGroup := RadioGroup( 2, 4, 5, 20 )
   LOCAL nKey

   oGroup:caption := "Page"
   oGroup:addItem( RadioButto( 3, 6, "Portrait" ) )
   oGroup:addItem( RadioButto( 4, 6, "Landscape" ) )

   Scroll()
   DispOutAt( 7, 4, "Up and Down select a button. Esc exits." )
   oGroup:setFocus()
   oGroup:select( 1 )

   DO WHILE .T.
      DispOutAt( 9, 4, "Selected: " + PadR( oGroup:getItem( oGroup:buffer ):caption, 10 ) )
      nKey := Inkey( 0, INKEY_KEYBOARD )
      IF nKey == K_ESC
         EXIT
      ELSEIF nKey == K_DOWN
         oGroup:nextItem()
      ELSEIF nKey == K_UP
         oGroup:prevItem()
      ENDIF
   ENDDO

   oGroup:killFocus()

   RETURN
