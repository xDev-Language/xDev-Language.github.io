/*
 * $DOC$
 * $NAME$
 * PopUpMenu
 *
 * $ONELINER$
 * Vertical menu that opens over the screen
 *
 * $SYNTAX$
 * PopUp( [nTop], [nLeft], [nBottom], [nRight] ) --> oPopUp
 *
 * $ARGUMENTS$
 * `nTop, nLeft, nBottom, nRight`: the screen area of the menu. Without nTop or nLeft the
 * menu follows nBottom or nRight, or it is centered.
 *
 * $RETURNS$
 * A new PopUpMenu object, closed and without items.
 *
 * $DESCRIPTION$
 * A pop-up menu holds MenuItem objects. open() saves the screen and draws the menu,
 * close() restores the screen.
 *
 * The size follows the items, and the menu is moved when it would not fit on the screen. A
 * submenu opens to the right of its item.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `border` | Eight characters of the box and three of the separator line, or an empty text for no border. The default is a single line. |
 * | `bottom` | Bottom screen row. |
 * | `cargo` | Any value of the program. |
 * | `colorSpec` | Six colors: item, selected item, accelerator key, accelerator key of the selected item, disabled item, border. |
 * | `current` | Number of the selected item, 0 when none is selected. Read-only. |
 * | `itemCount` | Number of items. Read-only. |
 * | `left` | Left screen column. |
 * | `right` | Right screen column. |
 * | `top` | Top screen row. |
 * | `width` | Width needed by the widest item. Read-only. |
 *
 * $METHODS$
 * **Items**
 *
 * | Method | Description |
 * |---|---|
 * | `addItem( oMenuItem ) --> self` | Adds an item at the end. |
 * | `delItem( nPosition ) --> self` | Removes an item. |
 * | `getItem( nPosition ) --> oMenuItem` | Returns an item, or NIL when there is no such item. |
 * | `insItem( nPosition, oMenuItem ) --> self` | Inserts an item before an existing one. |
 * | `setItem( nPosition, oMenuItem ) --> self` | Replaces an item. |
 *
 * **Display and selection**
 *
 * | Method | Description |
 * |---|---|
 * | `close( [lCloseChild] ) --> self` | Closes the menu and restores the screen. The open submenu is closed first, unless lCloseChild is .F. |
 * | `display() --> self` | Draws the open menu. |
 * | `getAccel( nKey ) --> nPosition` | Returns the item whose accelerator key is nKey, or 0. |
 * | `getFirst() --> nPosition` | Returns the first item that can be selected, or 0. |
 * | `getLast() --> nPosition` | Returns the last item that can be selected, or 0. |
 * | `getNext() --> nPosition` | Returns the next item that can be selected, or 0. |
 * | `getPrev() --> nPosition` | Returns the previous item that can be selected, or 0. |
 * | `getShortct( nKey ) --> nPosition` | Returns the item whose shortcut key is nKey, or 0. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns the number of the item under the mouse, HTSEPARATOR or a border constant, otherwise HTNOWHERE. |
 * | `isOpen() --> lOpen` | Returns .T. when the menu is open. |
 * | `open() --> self` | Opens the menu. |
 * | `select( nPosition ) --> self` | Makes an item the selected one, 0 selects none. Call display() to show the change. |
 *
 * $NOTES$
 * The program reads the keys and runs the selected item, as in the example.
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
 * button.ch for the HT constants and MENU_SEPARATOR
 *
 * $SEEALSO$
 * MenuItem, TopBarMenu
 *
 * $DOCEND$
 */

#include "button.ch"
#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL oMenu := PopUp( 2, 4 )
   LOCAL nKey

   oMenu:addItem( MenuItem( "New", {|| DispOutAt( 10, 4, "New " ) } ) )
   oMenu:addItem( MenuItem( "Open", {|| DispOutAt( 10, 4, "Open" ) } ) )
   oMenu:addItem( MenuItem( MENU_SEPARATOR ) )
   oMenu:addItem( MenuItem( "Save", {|| DispOutAt( 10, 4, "Save" ) } ) )

   Scroll()
   DispOutAt( 12, 4, "Up, Down and Enter. Esc exits." )
   oMenu:open()
   oMenu:select( oMenu:getFirst() )

   DO WHILE .T.
      oMenu:display()
      nKey := Inkey( 0, INKEY_KEYBOARD )
      IF nKey == K_ESC
         EXIT
      ELSEIF nKey == K_DOWN .AND. oMenu:getNext() > 0
         oMenu:select( oMenu:getNext() )
      ELSEIF nKey == K_UP .AND. oMenu:getPrev() > 0
         oMenu:select( oMenu:getPrev() )
      ELSEIF nKey == K_ENTER
         Eval( oMenu:getItem( oMenu:current ):data )
      ENDIF
   ENDDO

   oMenu:close()

   RETURN
