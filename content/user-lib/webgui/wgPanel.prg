/*
 * $DOC$
 * $NAME$
 * wgPanel
 *
 * $ONELINER$
 * Container for the controls on a sidebar page
 *
 * $SYNTAX$
 * oSidebar:Panel( nPage ) --> oPanel
 *
 * $ARGUMENTS$
 * `nPage` One-based page number returned by `oSidebar:Add()`.
 *
 * $RETURNS$
 * The `wgPanel` for the page.
 *
 * $DESCRIPTION$
 * Pass the panel to constructors of controls that belong to the page. The panel stacks them vertically. The sidebar shows the panel when its page is selected.
 *
 * $CATEGORY$
 * User libraries WebGUI
 *
 * $SEEALSO$
 * wgSidebar, wgBox, wgColumn
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oWindow, oSide, oPanel, oName, oButton, oStatus, nPage

   // The picture of the page. With your own picture these lines are not needed
   MemoWrit( "person.svg", '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ' + ;
      'stroke="#424242" stroke-width="1.5"><circle cx="12" cy="8" r="4"/><path d="M4 21c0-5 16-5 16 0"/></svg>', .F. )

   oWindow := wgWindow():New( "wgPanel", 720, 420 )

   oSide := wgSidebar():New( oWindow )
   nPage := oSide:Add( "Person", "person.svg" )

   // The panel of the page places its controls one under another
   oPanel := oSide:Panel( nPage )
   oName := wgEdit():New( oPanel, "", "Name" )
   oButton := wgButton():New( oPanel, "Greet" )
   oButton:onClick := {|| oStatus:text := "Hello " + oName:value + "!" }

   oSide:value := nPage

   oStatus := wgLabel():New( oWindow, "Fill the field of the panel" )

   oWindow:Run()

RETURN
