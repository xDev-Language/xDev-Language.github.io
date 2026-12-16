/*
 * $DOC$
 * $NAME$
 * wgRow
 *
 * $ONELINER$
 * Lay out controls horizontally
 *
 * $SYNTAX$
 * wgRow():New( oParent ) --> oRow
 *
 * $ARGUMENTS$
 * `oParent` Window or layout container.
 *
 * $RETURNS$
 * The row object.
 *
 * $DESCRIPTION$
 * Pass the row as the parent of its child controls. It places them side by side in creation order. Children with `:grow := .T.` share the remaining width.
 *
 * $CATEGORY$
 * User libraries WebGUI
 *
 * $SEEALSO$
 * wgBox, wgControl, wgColumn
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oWindow, oRow, oName, oButton, oNames

   oWindow := wgWindow():New( "wgRow", 520, 240 )

   // The field and the button side by side, the field takes the room the button leaves
   oRow := wgRow():New( oWindow )
   oName := wgEdit():New( oRow, "", "Name" )
   oName:grow := .T.
   oButton := wgButton():New( oRow, "Add" )

   // The line under the row
   oNames := wgLabel():New( oWindow, "" )
   oButton:onClick := {|| oNames:text := oNames:text + oName:value + " " }

   oWindow:Run()

RETURN
