/*
 * $DOC$
 * $NAME$
 * wgLabel
 *
 * $ONELINER$
 * Display text in a WebGUI container
 *
 * $SYNTAX$
 * wgLabel():New( oParent, [cText] ) --> oLabel
 *
 * $ARGUMENTS$
 * `oParent` Window or layout container.
 * `cText` Initial text. Omit it to start with an empty label.
 *
 * $RETURNS$
 * The label object.
 *
 * $DESCRIPTION$
 * Assign `oLabel:text` to update the displayed text, for example from the `onClick` block of a button.
 *
 * $CATEGORY$
 * User libraries WebGUI
 *
 * $SEEALSO$
 * wgControl, wgButton, wgRow
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oWindow, oLabel, oButton

   oWindow := wgWindow():New( "wgLabel", 420, 200 )

   // The text of the label changes after a click
   oLabel := wgLabel():New( oWindow, "Click the button" )
   oButton := wgButton():New( oWindow, "What time is it?" )
   oButton:onClick := {|| oLabel:text := "It is " + Time() }

   oWindow:Run()

RETURN
