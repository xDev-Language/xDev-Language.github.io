/*
 * $DOC$
 * $NAME$
 * wgSidebar
 *
 * $ONELINER$
 * Add an icon strip and a page panel to a window
 *
 * $SYNTAX$
 * wgSidebar():New( oWindow, [nWidth] ) --> oSidebar
 * oSidebar:Add( cTitle, cPicture, [cToolTip] ) --> nPage
 * oSidebar:Panel( nPage ) --> oPanel
 * oSidebar:AddAction( nPage, cPicture, bAction, [cToolTip] ) --> oSidebar
 * oSidebar:AddButton( cPicture, bAction, [cToolTip] ) --> oSidebar
 * oSidebar:onChange := {| oSidebar | ... }
 *
 * $ARGUMENTS$
 * `oWindow` Window that owns the sidebar.
 * `nWidth` Initial width of the page panel in logical pixels. The default is 260.
 * `cTitle` Title shown in the page header.
 * `cPicture` PNG, SVG, JPEG, GIF or BMP icon. The library looks up an embedded resource by filename or stem, then tries the file.
 * `cToolTip` Optional tooltip. For a page icon the default is `cTitle`.
 * `nPage` One-based page number returned by `Add()`.
 * `bAction` Block that receives the sidebar when the button is clicked.
 *
 * $RETURNS$
 * `New()` returns the sidebar, `Add()` returns the new page number, and `Panel()` returns its `wgPanel`. `AddAction()` and `AddButton()` return the sidebar.
 *
 * $DESCRIPTION$
 * The icon strip sits at the left edge of the window. Add pages and place controls in the containers returned by `Panel()`. `AddAction()` puts a button in one page's header. `AddButton()` puts a button at the bottom of the strip, where it is available with any page.
 *
 * `:value` is the number of the visible page. It starts at 0 with the panel hidden. Clicking an icon opens its page, and clicking the same icon again hides the panel. Both actions run `onChange`. Assign `:value` to select a page from xDev or assign 0 to hide it.
 *
 * The strip remains visible when the page panel is hidden. The user can drag the right edge of the panel. Assign `:width` to set the panel width from xDev.
 *
 * $NOTES$
 * See `webgui-sidebar.prg` in Examples for a sidebar next to a split.
 *
 * $CATEGORY$
 * User libraries WebGUI
 *
 * $SEEALSO$
 * wgWindow, wgControl, wgPanel, wgSplit
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oWindow, oSide, oStatus, nNotes, nSearch

   // The pictures of the example. With your own pictures these lines are not needed
   MemoWrit( "notes.svg", IconSvg( '<path d="M6 3h12v18H6z M9 8h6 M9 12h6"/>' ), .F. )
   MemoWrit( "search.svg", IconSvg( '<circle cx="10" cy="10" r="6"/><path d="M15 15l6 6"/>' ), .F. )
   MemoWrit( "clear.svg", IconSvg( '<path d="M6 6l12 12M18 6L6 18"/>' ), .F. )

   oWindow := wgWindow():New( "wgSidebar", 800, 480 )

   oSide := wgSidebar():New( oWindow )
   oSide:onChange := {| o | oStatus:text := "Page " + LTrim( Str( o:value ) ) }

   // Page 1 with an action in its header
   nNotes := oSide:Add( "Notes", "notes.svg" )
   wgEdit():New( oSide:Panel( nNotes ), "", "A note" )
   oSide:AddAction( nNotes, "clear.svg", {|| oStatus:text := "" }, "Clear" )

   // Page 2
   nSearch := oSide:Add( "Search", "search.svg" )
   wgEdit():New( oSide:Panel( nSearch ), "", "Text to find" )

   // The window starts with page 1 shown
   oSide:value := nNotes

   oStatus := wgLabel():New( oWindow, "Click the pictures of the strip" )

   oWindow:Run()

RETURN

// An SVG picture of 24 x 24 points drawn with dark grey lines
FUNCTION IconSvg( cShape )

RETURN '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="#424242" ' + ;
   'stroke-width="1.5">' + cShape + '</svg>'
