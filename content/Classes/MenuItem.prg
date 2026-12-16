/*
 * $DOC$
 * $NAME$
 * MenuItem
 *
 * $ONELINER$
 * Item of a pop-up menu or a top bar menu
 *
 * $SYNTAX$
 * MenuItem( cCaption, bBlock | oPopUp, [nShortcut], [cMessage], [nId] ) --> oMenuItem
 *
 * $ARGUMENTS$
 * `cCaption`: the text of the item. `MENU_SEPARATOR` creates a separator line.
 * `bBlock`: the code block that runs the command of the item.
 * `oPopUp`: a PopUpMenu object used as a submenu.
 * `nShortcut`: the Inkey() code of the shortcut key. The default is 0, no key.
 * `cMessage`: the text that describes the item. The default is an empty text.
 * `nId`: a number that identifies the item. The default is 0.
 *
 * $RETURNS$
 * A new MenuItem object, or NIL when cCaption is not a string or an item other than a
 * separator has no block and no submenu.
 *
 * $DESCRIPTION$
 * A menu item holds a caption and either a code block or a submenu. Add it to a menu with
 * addItem() of PopUpMenu or TopBarMenu.
 *
 * The `&` in a caption marks the next character as the accelerator key. The `&` itself is
 * not shown.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `caption` | Text of the item. |
 * | `cargo` | Any value of the program. |
 * | `checked` | .T. shows the check mark. A pop-up menu draws it. |
 * | `data` | Code block or PopUpMenu object of the item. NIL for a separator. |
 * | `enabled` | .F. makes the item impossible to select. |
 * | `id` | Number that identifies the item. |
 * | `message` | Text that describes the item. The program can show it on a status line. |
 * | `shortcut` | Inkey() code of the shortcut key, 0 when there is none. |
 * | `style` | Two characters: the check mark and the mark of a submenu. The default is `√►`. |
 *
 * $METHODS$
 * | Method | Description |
 * |---|---|
 * | `isPopUp() --> lPopUp` | Returns .T. when `data` holds a PopUpMenu object. |
 *
 * $NOTES$
 * An item belongs to one menu. Remove it with delItem() before adding it to another one.
 * The same is true for a submenu and its item.
 *
 * The program runs the command itself with `Eval( oMenuItem:data )`.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Item 101: Open a file
 * Submenu: no
 * The command runs
 *
 * $CATEGORY$
 * Classes
 *
 * $HEADER$
 * button.ch for MENU_SEPARATOR
 *
 * $SEEALSO$
 * PopUpMenu, TopBarMenu
 *
 * $DOCEND$
 */

#include "inkey.ch"

PROCEDURE Main()

   LOCAL oItem := MenuItem( "&Open", {|| QOut( "The command runs" ) }, K_F3, "Open a file", 101 )

   QOut( "Item " + LTrim( Str( oItem:id ) ) + ": " + oItem:message )
   QOut( "Submenu: " + IIF( oItem:isPopUp(), "yes", "no" ) )
   Eval( oItem:data )

   RETURN
