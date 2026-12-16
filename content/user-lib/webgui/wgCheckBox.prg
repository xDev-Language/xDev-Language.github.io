/*
 * $DOC$
 * $NAME$
 * wgCheckBox
 *
 * $ONELINER$
 * Edit a logical value with a check box
 *
 * $SYNTAX$
 * wgCheckBox():New( oParent, [cText], [lChecked] ) --> oCheckBox
 * oCheckBox:onChange := {| oCheckBox | ... }
 *
 * $ARGUMENTS$
 * `oParent` Window or layout container.
 * `cText` Caption displayed next to the check box.
 * `lChecked` Initial state. The default is `.F.`.
 *
 * $RETURNS$
 * The check box object.
 *
 * $DESCRIPTION$
 * `:value` is `.T.` when checked and `.F.` when clear. `onChange` runs when the user toggles the check box. Assign `:text` to change the caption.
 *
 * $CATEGORY$
 * User libraries WebGUI
 *
 * $SEEALSO$
 * wgControl, wgComboBox, wgGet
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oWindow, oNews, oStatus

   oWindow := wgWindow():New( "wgCheckBox", 420, 200 )

   // A check box that starts checked
   oNews := wgCheckBox():New( oWindow, "Send me the news", .T. )
   oStatus := wgLabel():New( oWindow, "The news: yes" )

   oNews:onChange := {| o | oStatus:text := "The news: " + IIF( o:value, "yes", "no" ) }

   oWindow:Run()

RETURN
