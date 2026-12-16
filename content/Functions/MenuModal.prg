/*
 * $DOC$
 * $NAME$
 * MenuModal()
 *
 * $ONELINER$
 * Activate a top bar menu
 *
 * $SYNTAX$
 * MenuModal( oTopBar, nSelection, [nMsgRow], [nMsgLeft], [nMsgRight], [cMsgColor], [GetList] ) --> nMenuItemID
 *
 * $ARGUMENTS$
 * `oTopBar`: a TopBarMenu object with its items. A PopUpMenu object can
 * be the top menu too.
 * `nSelection`: the item of the top menu selected at the start. With 0
 * the first key or click selects an item.
 * `nMsgRow`, `nMsgLeft`, `nMsgRight`: the row and the columns where the
 * messages of the items are shown. Without all three no message is
 * shown.
 * `cMsgColor`: the color of the messages. The default is the standard
 * color of SetColor().
 * `GetList`: accepted and not used.
 *
 * $RETURNS$
 * The `id` of the chosen item. -1 when the user leaves the top menu with
 * Esc. 0 when the item of `nSelection` is disabled.
 *
 * $DESCRIPTION$
 * MenuModal() shows the menu, waits for the user to choose an item,
 * evaluates the code block of that item and returns its `id`. It takes
 * one choice and ends. A program that keeps its menu active calls it in
 * a loop.
 *
 * Left and Right go round the items of the top bar, also when a submenu
 * is open. Down or Enter opens the submenu of the selected item. Up and
 * Down go round the items of a submenu and pass separators and disabled
 * items. Enter chooses the selected item. Esc closes one submenu, on the
 * top menu it ends MenuModal().
 *
 * The letter marked in the caption of an item selects it in the current
 * menu. Alt and the letter select an item of the top bar. The shortcut
 * key of an item works from any place of the menu.
 *
 * A click on an item of the top bar opens its submenu, a second click on
 * it closes the submenu. A click on an item of a submenu chooses it. A
 * drag with the button down selects the items under the mouse. A click
 * outside the menus closes a submenu.
 *
 * $NOTES$
 * The code block of an item gets the item as its argument. It runs with
 * the cursor from before MenuModal() and while its submenu is still on
 * the screen. The submenus are closed when MenuModal() returns.
 *
 * An item with `id` 0 is run, but MenuModal() does not end after it.
 *
 * A code block set with SetKey() runs for its key before the menu sees
 * the key.
 *
 * MenuModal() needs a screen driver. It clears the row of the messages at
 * the start and leaves it empty at the end. The cursor is restored when
 * it returns.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * button.ch
 *
 * $SEEALSO$
 * TopBarMenu, PopUpMenu, MenuItem, IsShortCut(), ReadModal(), AChoice()
 *
 * $DOCEND$
 */

#include "inkey.ch"
#include "button.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

/* The ID of the item that ends the program */
#define ID_EXIT  3

PROCEDURE Main()

   LOCAL oBar  := TopBar( 0, 0, MaxCol() )
   LOCAL oFile := PopUp()
   LOCAL nId   := 0

   Scroll()

   oFile:addItem( MenuItem( "&Open", {|| DispOutAt( 10, 2, "Open was chosen" ) }, 0, "Opens a file", 1 ) )
   oFile:addItem( MenuItem( "&Save", {|| DispOutAt( 10, 2, "Save was chosen" ) }, K_F2, "Saves the file, also with F2", 2 ) )
   oFile:addItem( MenuItem( MENU_SEPARATOR ) )
   oFile:addItem( MenuItem( "E&xit", {|| NIL }, K_ALT_X, "Ends the program, also with Alt+X", ID_EXIT ) )
   oBar:addItem( MenuItem( "&File", oFile, 0, "The menu of the files", 10 ) )

   // the menu takes one choice at a time
   DO WHILE nId != ID_EXIT
      nId := MenuModal( oBar, 1, MaxRow(), 0, MaxCol(), "N/W" )
   ENDDO

RETURN
