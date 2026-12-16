/*
 * $DOC$
 * $NAME$
 * GtMsgBox()
 *
 * $ONELINER$
 * Show a message box with any buttons
 *
 * $SYNTAX$
 * GtMsgBox( cTitle, cText, [aButtons] ) --> nChoice
 *
 * $ARGUMENTS$
 * `cTitle`: the title of the message box.
 * `cText`: the message. A line break, `Chr( 10 )`, starts a new line. A
 * semicolon is an ordinary character here, unlike in Alert().
 * `aButtons`: an array of button labels in the order they appear. Omit it
 * or pass `NIL` or an empty array for a single button `OK`. The list ends
 * at the first item that is not a string. The items after it are not
 * shown.
 *
 * $RETURNS$
 * The number of the chosen button, starting at 1. Without `aButtons` the
 * button `OK` gives 1. The result is 0 when the user closes the box with
 * Esc or with the close button, when the driver has no message box, or
 * when the box could not be shown.
 *
 * $DESCRIPTION$
 * GtMsgBox() shows a modal message box over the window and waits until the
 * user chooses a button. The first button is the default one. Enter
 * chooses it. While the box is open the program gets no keys and no mouse
 * events.
 *
 * There are no constants for buttons or icons. The labels are any text
 * and the result is the position of the label in `aButtons`.
 *
 * - GTWVT draws its own dialog with the information icon, the text and
 *   the buttons in the given order on the right side, centered on the
 *   window. It opens the window first when it is not open yet.
 * - GTGLFW on Windows shows the task dialog of the system with the
 *   information icon. When that dialog is not available, it shows the same
 *   dialog as GTWVT. An empty `cTitle` gives the title of the window.
 * - GTSDL3 shows the message box of the system as an information box.
 * - GTXWC draws its own dialog centered on the window. Left, Right, Tab
 *   and Shift+Tab move between the buttons. Enter and Space choose the
 *   highlighted button. The text wraps at the width of the dialog and at
 *   most 20 lines are visible. Up, Down, PgUp, PgDn, Home, End and the
 *   mouse wheel scroll it. A line break in a label becomes a space.
 * - GTGLFW on Linux starts the question dialog program of the desktop.
 *   The first label replaces the button OK, the second one the button
 *   Cancel, more labels add buttons. Without `aButtons` the box has the
 *   two default buttons of that program and only the first one gives 1.
 *   With two or more buttons, closing the box gives 2, the same as the
 *   second button. When the program is missing the result is 0. On other
 *   systems GTGLFW returns 0 at once.
 * - GTANSI has no window. It shows nothing and returns 0.
 *
 * $NOTES$
 * GTXWC returns 0 without showing the box when `aButtons` has more than
 * 64 items, when a label is an empty string, when another dialog of the
 * driver is open, when the text is longer than 1 MB or when the screen is
 * too small for it.
 *
 * GtSetAlertMsgBox( .T. ) makes Alert() show the same message box.
 *
 * GtMsgBox() needs a screen driver. Without one it raises error 1901.
 * `cTitle` or `cText` that is missing or not a string, and `aButtons` that
 * is neither an array nor `NIL`, raise argument error 1102, also without
 * a screen driver.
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
 * Alert(), GtSetAlertMsgBox(), GtIsAlertMsgBox(), GtFileDialog(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nChoice

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtMsgBox() } ), 1102 )
   s_Check( 'No text: error 1102             ', s_ErrorCode( {|| GtMsgBox( "Title" ) } ), 1102 )
   s_Check( 'Number as title: error 1102     ', s_ErrorCode( {|| GtMsgBox( 1, "Text" ) } ), 1102 )
   s_Check( 'Number as text: error 1102      ', s_ErrorCode( {|| GtMsgBox( "Title", 1 ) } ), 1102 )
   s_Check( 'Text as buttons: error 1102     ', s_ErrorCode( {|| GtMsgBox( "Title", "Text", "OK" ) } ), 1102 )

   // The next call opens a message box: the user must click a button or press Esc to go on
   nChoice := GtMsgBox( "GtMsgBox() test", "Save the changes?", { "Yes", "No", "Cancel" } )
   s_Check( 'Choice from 0 to 3              ', nChoice >= 0 .AND. nChoice <= 3, .T. )
   QOut( "Choice:", nChoice )

   // wait for a key before the window closes
   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
