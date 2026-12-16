/*
 * $DOC$
 * $NAME$
 * ListBox
 *
 * $ONELINER$
 * List of items from which the user selects one
 *
 * $SYNTAX$
 * ListBox( nTop, nLeft, nBottom, nRight, [lDropDown] ) --> oListBox
 *
 * $ARGUMENTS$
 * `nTop, nLeft, nBottom, nRight`: the screen area of the list box.
 * `lDropDown`: .T. creates a drop-down list that starts closed. The default is .F.
 *
 * $RETURNS$
 * A new ListBox object without items, or NIL when a coordinate is not a number.
 *
 * $DESCRIPTION$
 * Each item of a list box has a text and data of any type. The user sees the text, the
 * program can keep its own value in the data.
 *
 * A drop-down list shows the selected item on its top row. open() shows the list below it
 * and close() restores the screen.
 *
 * The `&` in a caption marks the next character as the accelerator key. The `&` itself is
 * not shown.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `bitmap` | Kept for compatibility. The text screen does not use it. |
 * | `bottom` | Bottom screen row. |
 * | `buffer` | Number of the selected item, 0 when none is selected. Read-only. |
 * | `capCol` | Screen column of the caption. |
 * | `capRow` | Screen row of the caption. |
 * | `caption` | Text that describes the list box. |
 * | `cargo` | Any value of the program. |
 * | `coldBox` | Box drawn without the input focus: 8 or 9 characters, or an empty text for no box. The default is a single line. |
 * | `colorSpec` | Seven colors: other items, selected item, other items with focus, selected item with focus, border, caption, accelerator key. A drop-down list has an eighth color for its button. |
 * | `dropDown` | .T. for a drop-down list. Read-only. |
 * | `fBlock` | Code block evaluated without arguments when the object receives or loses the input focus. |
 * | `hasFocus` | .T. when the list box has the input focus. Read-only. |
 * | `hotBox` | Box drawn with the input focus. The default is a double line. |
 * | `isOpen` | .T. when the list is visible. Read-only. |
 * | `itemCount` | Number of items. Read-only. |
 * | `left` | Left screen column. |
 * | `message` | Text that describes the list box. The program can show it on a status line. |
 * | `right` | Right screen column. |
 * | `sBlock` | Code block evaluated without arguments when another item is selected. |
 * | `top` | Top screen row. |
 * | `topItem` | Number of the first visible item. |
 * | `typeOut` | .T. when the list has no items. Read-only. |
 * | `vScroll` | Vertical Scrollbar object of the list, or NIL. |
 *
 * $METHODS$
 * **Items**
 *
 * | Method | Description |
 * |---|---|
 * | `addItem( cText, [xData] ) --> self` | Adds an item at the end. |
 * | `delItem( nPosition ) --> self` | Removes an item. |
 * | `findText( cText, [nPosition], [lCaseSensitive], [lExact] ) --> nPosition` | Searches from nPosition to the end and then from the start. Returns the number of the item or 0. The search is case-sensitive by default. SET EXACT gives the default of lExact. |
 * | `getData( nPosition ) --> xData` | Returns the data of an item. |
 * | `getItem( nPosition ) --> aItem` | Returns `{ cText, xData }`, or NIL when there is no such item. |
 * | `getText( nPosition ) --> cText` | Returns the text of an item. |
 * | `insItem( nPosition, cText, [xData] ) --> self` | Inserts an item before an existing one. |
 * | `setData( nPosition, xData ) --> self` | Changes the data of an item. |
 * | `setItem( nPosition, aItem ) --> self` | Replaces an item with `{ cText, xData }`. |
 * | `setText( nPosition, cText ) --> self` | Changes the text of an item. |
 *
 * **Display and selection**
 *
 * | Method | Description |
 * |---|---|
 * | `close() --> self` | Closes a drop-down list and restores the screen under it. |
 * | `display() --> self` | Draws the list box and its caption. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns the number of the item under the mouse, or HTCAPTION, HTCLIENT, HTDROPBUTTON, a border or scroll bar constant, otherwise HTNOWHERE. |
 * | `killFocus() --> self` | Takes the input focus away and closes a drop-down list. |
 * | `nextItem() --> self` | Selects the next item. Works only with the input focus. |
 * | `open() --> self` | Opens a drop-down list. |
 * | `prevItem() --> self` | Selects the previous item. Works only with the input focus. |
 * | `scroll( nMethod ) --> self` | Scrolls the list. nMethod is HTSCROLLUNITDEC, HTSCROLLUNITINC, HTSCROLLBLOCKDEC, HTSCROLLBLOCKINC or HTSCROLLTHUMBDRAG. |
 * | `select( nPosition ) --> self` | Selects an item and scrolls the list to show it. |
 * | `setFocus() --> self` | Gives the input focus to the list box and hides the cursor. |
 *
 * $NOTES$
 * READ edits only Get objects. The program reads the keys and calls the methods of this
 * object, as in the example.
 *
 * A Scrollbar object can belong to one list box only.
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
 * Scrollbar, RadioGroup, TBrowse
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

   LOCAL oList := ListBox( 2, 4, 7, 20 )
   LOCAL nKey

   oList:addItem( "Gdańsk", 58 )
   oList:addItem( "Kraków", 12 )
   oList:addItem( "Warszawa", 22 )

   Scroll()
   DispOutAt( 9, 4, "Up and Down select a city. Esc exits." )
   oList:setFocus()
   oList:select( 1 )

   DO WHILE .T.
      DispOutAt( 11, 4, "Area code: " + Str( oList:getData( oList:buffer ), 2 ) )
      nKey := Inkey( 0, INKEY_KEYBOARD )
      IF nKey == K_ESC
         EXIT
      ELSEIF nKey == K_DOWN
         oList:nextItem()
      ELSEIF nKey == K_UP
         oList:prevItem()
      ENDIF
   ENDDO

   oList:killFocus()

   RETURN
