/*
 * $DOC$
 * $NAME$
 * wgButton
 *
 * $ONELINER$
 * Run an xDev code block from a button
 *
 * $SYNTAX$
 * wgButton():New( oParent, [cText] ) --> oButton
 * oButton:onClick := {| oButton | ... }
 *
 * $ARGUMENTS$
 * `oParent` Window or layout container.
 * `cText` Button caption.
 *
 * $RETURNS$
 * The button object.
 *
 * $DESCRIPTION$
 * When the user activates the button, the `onClick` block receives the button. Assign `:text` to change its caption or `:enabled` to control whether it can be used.
 *
 * $CATEGORY$
 * User libraries WebGUI
 *
 * $SEEALSO$
 * wgControl, wgLabel, wgMenu
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oWindow, oRow, oHello, oClose, oStatus

   oWindow := wgWindow():New( "wgButton", 420, 200 )

   // Two buttons side by side
   oRow := wgRow():New( oWindow )
   oHello := wgButton():New( oRow, "Hello" )
   oClose := wgButton():New( oRow, "Close" )
   oStatus := wgLabel():New( oWindow, "" )

   oHello:onClick := {| o | oStatus:text := "Clicked: " + o:text }
   oClose:onClick := {|| oWindow:Close() }

   oWindow:Run()

RETURN
