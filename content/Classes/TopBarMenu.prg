/*
 * $DOC$
 * $NAME$
 * TopBarMenu
 *
 * $ONELINER$
 * Horizontal menu in one screen row
 *
 * $SYNTAX$
 * TopBar( nRow, nLeft, nRight ) --> oTopBar
 *
 * $ARGUMENTS$
 * `nRow`: the screen row of the menu.
 * `nLeft, nRight`: the first and the last screen column of the menu.
 *
 * $RETURNS$
 * A new TopBarMenu object without items, or NIL when an argument is not a number.
 *
 * $DESCRIPTION$
 * A top bar menu holds MenuItem objects side by side. An item usually has a PopUpMenu
 * object as its submenu. display() places each submenu under its item.
 *
 * The accelerator keys work together with Alt.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `cargo` | Any value of the program. |
 * | `colorSpec` | Six colors: item, selected item, accelerator key, accelerator key of the selected item, disabled item, border. The bar has no border and does not use the sixth one. |
 * | `current` | Number of the selected item, 0 when none is selected. |
 * | `itemCount` | Number of items. Read-only. |
 * | `left` | First screen column. |
 * | `right` | Last screen column. |
 * | `row` | Screen row. |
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
 * | `display() --> self` | Draws the menu. |
 * | `getAccel( nKey ) --> nPosition` | Returns the item for an Alt key, for example K_ALT_F, or 0. |
 * | `getFirst() --> nPosition` | Returns the first item that can be selected, or 0. |
 * | `getLast() --> nPosition` | Returns the last item that can be selected, or 0. |
 * | `getNext() --> nPosition` | Returns the next item that can be selected, or 0. |
 * | `getPrev() --> nPosition` | Returns the previous item that can be selected, or 0. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns the number of the item under the mouse, otherwise HTNOWHERE. |
 * | `select( nPosition ) --> self` | Makes an item the selected one, 0 selects none. Call display() to show the change. |
 *
 * $NOTES$
 * The program reads the keys and opens the submenus, as in the example.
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
 * MenuItem, PopUpMenu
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

   LOCAL oBar  := TopBar( 0, 0, MaxCol() )
   LOCAL oFile := PopUp()
   LOCAL oHelp := PopUp()
   LOCAL oMenu
   LOCAL nKey

   oFile:addItem( MenuItem( "Open", {|| NIL } ) )
   oFile:addItem( MenuItem( "Save", {|| NIL } ) )
   oHelp:addItem( MenuItem( "About", {|| NIL } ) )
   oBar:addItem( MenuItem( "&File", oFile ) )
   oBar:addItem( MenuItem( "&Help", oHelp ) )

   Scroll()
   DispOutAt( 8, 4, "Left and Right change the menu. Esc exits." )
   oBar:select( 1 )

   DO WHILE .T.
      oBar:display()
      oMenu := oBar:getItem( oBar:current ):data
      oMenu:open()
      nKey := Inkey( 0, INKEY_KEYBOARD )
      oMenu:close()
      IF nKey == K_ESC
         EXIT
      ELSEIF nKey == K_RIGHT .AND. oBar:getNext() > 0
         oBar:select( oBar:getNext() )
      ELSEIF nKey == K_LEFT .AND. oBar:getPrev() > 0
         oBar:select( oBar:getPrev() )
      ENDIF
   ENDDO

   RETURN
