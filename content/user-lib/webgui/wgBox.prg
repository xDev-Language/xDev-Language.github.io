/*
 * $DOC$
 * $NAME$
 * wgBox
 *
 * $ONELINER$
 * Base class for WebGUI layout containers
 *
 * $DESCRIPTION$
 * `wgBox` derives from `wgControl` and is the base class for `wgColumn`, `wgRow` and `wgPanel`. These containers can be passed as the parent of child controls. Create a row or column with `New()` or get a page panel from `wgSidebar:Panel()`.
 *
 * $CATEGORY$
 * User libraries WebGUI
 *
 * $SEEALSO$
 * wgControl, wgColumn, wgRow, wgPanel
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oWindow, oRow, oColumn

   oWindow := wgWindow():New( "wgBox", 520, 320 )

   // The same procedure fills a row and a column
   oRow := wgRow():New( oWindow )
   AddButtons( oRow )
   oColumn := wgColumn():New( oWindow )
   AddButtons( oColumn )

   oWindow:Run()

RETURN

// Three buttons in any box
PROCEDURE AddButtons( oBox )

   wgButton():New( oBox, "One" )
   wgButton():New( oBox, "Two" )
   wgButton():New( oBox, "Three" )

RETURN
