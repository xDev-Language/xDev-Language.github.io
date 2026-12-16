/*
 * $DOC$
 * $NAME$
 * wgColumn
 *
 * $ONELINER$
 * Lay out controls vertically
 *
 * $SYNTAX$
 * wgColumn():New( oParent ) --> oColumn
 *
 * $ARGUMENTS$
 * `oParent` Window or layout container.
 *
 * $RETURNS$
 * The column object.
 *
 * $DESCRIPTION$
 * Pass the column as the parent of its child controls. It stacks them from top to bottom in creation order. Children with `:grow := .T.` share the remaining height. `wgSplit:Panel()` also returns a column.
 *
 * $CATEGORY$
 * User libraries WebGUI
 *
 * $SEEALSO$
 * wgBox, wgControl, wgRow, wgSplit
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oWindow, oRow, oLeft, oRight

   oWindow := wgWindow():New( "wgColumn", 560, 300 )

   // Two columns side by side that share the width of the row
   oRow := wgRow():New( oWindow )
   oLeft := wgColumn():New( oRow )
   oLeft:grow := .T.
   oRight := wgColumn():New( oRow )
   oRight:grow := .T.

   // The fields of a column stand one under another
   wgEdit():New( oLeft, "", "First name" )
   wgEdit():New( oLeft, "", "City" )
   wgEdit():New( oRight, "", "Last name" )
   wgEdit():New( oRight, "", "Country" )

   oWindow:Run()

RETURN
