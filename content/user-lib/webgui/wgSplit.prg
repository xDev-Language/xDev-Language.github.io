/*
 * $DOC$
 * $NAME$
 * wgSplit
 *
 * $ONELINER$
 * Divide a layout into two resizable columns
 *
 * $SYNTAX$
 * wgSplit():New( oParent, [nPosition] ) --> oSplit
 * oSplit:Panel( nPart ) --> oColumn
 * oSplit:onChange := {| oSplit | ... }
 *
 * $ARGUMENTS$
 * `oParent` Window or layout container.
 * `nPosition` Initial width of the left column in logical pixels. The default is 300.
 * `nPart` 1 for the left column or 2 for the right column.
 *
 * $RETURNS$
 * `New()` returns the split. `Panel()` returns the requested `wgColumn`.
 *
 * $DESCRIPTION$
 * The split takes the remaining space in its parent. Pass the columns returned by `Panel()` as parents of the controls in each part. The user can drag the divider between them. `:value` contains the left column's width and can be assigned from xDev. `onChange` runs when the user releases the divider.
 *
 * $CATEGORY$
 * User libraries WebGUI
 *
 * $SEEALSO$
 * wgColumn, wgControl, wgSidebar
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oWindow, oSplit, oLeft, oRight, oStatus

   oWindow := wgWindow():New( "wgSplit", 640, 360 )

   // The left part starts 200 pixels wide
   oSplit := wgSplit():New( oWindow, 200 )
   oSplit:onChange := {| o | oStatus:text := "Left part: " + LTrim( Str( o:value ) ) + " pixels" }

   // Every part is a column
   oLeft := oSplit:Panel( 1 )
   wgLabel():New( oLeft, "Left part" )
   oRight := oSplit:Panel( 2 )
   oStatus := wgLabel():New( oRight, "Drag the line between the parts" )

   oWindow:Run()

RETURN
