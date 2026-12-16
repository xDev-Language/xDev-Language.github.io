/*
 * $DOC$
 * $NAME$
 * IsShortCut()
 *
 * $ONELINER$
 * Run the menu item that has a shortcut key
 *
 * $SYNTAX$
 * IsShortCut( oMenu, nKey, [@nID] ) --> lFound
 *
 * $ARGUMENTS$
 * `oMenu`: a TopBarMenu or PopUpMenu object with its items.
 * `nKey`: the key code, as returned by Inkey().
 * `nID`: a variable passed by reference. It gets the `id` of the item
 * that was run. It stays unchanged when no item is found.
 *
 * $RETURNS$
 * `.T.` when an item with the shortcut key was found and run, `.F.` when
 * there is none.
 *
 * $DESCRIPTION$
 * IsShortCut() looks for `nKey` among the shortcut keys of the items of
 * `oMenu` and of all its submenus. It evaluates the code block of the
 * first item it finds. The block gets the item as its argument. The menu
 * is not opened or drawn.
 *
 * Use it in the key loop of a program, so the shortcut keys work while
 * the menu is closed. ReadModal() calls it for the keys of its menu.
 * MenuModal() handles the shortcut keys itself.
 *
 * $NOTES$
 * Disabled items are skipped, also with everything in their submenus.
 *
 * The found item becomes the selected item of its menu.
 *
 * The key 0, which Inkey() returns when no key waits, is the shortcut of
 * no item. The result is then `.F.`.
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
 * MenuModal(), ReadModal(), MenuItem, PopUpMenu, TopBarMenu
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
   LOCAL nId   := 0

   oFile:addItem( MenuItem( "&Open", {|| QOut( "Open runs" ) }, K_F3, "Opens a file", 1 ) )
   oFile:addItem( MenuItem( "&Save", {|| QOut( "Save runs" ) }, K_F2, "Saves the file", 2 ) )
   oBar:addItem( MenuItem( "&File", oFile ) )

   Check( "F2 is found         ", IsShortCut( oBar, K_F2, @nId ), .T. )
   Check( "The ID of Save      ", nId, 2 )
   Check( "F5 is not found     ", IsShortCut( oBar, K_F5 ), .F. )
   Check( "The key 0           ", IsShortCut( oBar, 0 ), .F. )

   oFile:getItem( 1 ):enabled := .F.
   Check( "A disabled item     ", IsShortCut( oBar, K_F3 ), .F. )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
