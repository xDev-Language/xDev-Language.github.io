/*
 * $DOC$
 * $NAME$
 * GtSetAlertMsgBox()
 *
 * $ONELINER$
 * Set whether Alert() shows a message box in place of its text box
 *
 * $SYNTAX$
 * GtSetAlertMsgBox( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` makes Alert() show the message box of the driver, `.F.`
 * gives back the text box.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetAlertMsgBox( .T. ) makes Alert() show the same message box as
 * GtMsgBox() in place of the text box drawn in the cells of the screen.
 * GtSetAlertMsgBox( .F. ) gives back the text box. GtIsAlertMsgBox()
 * returns the new state at once. The setting is off when the program
 * starts.
 *
 * With the setting on, Alert() works this way:
 *
 * - A semicolon in the message still starts a new line.
 * - The items of `aOptions` are the buttons. Without them the box has the
 *   button `OK`.
 * - The title of the box is the title of the window.
 * - The color argument is not used.
 * - The result is the number of the chosen button, 0 for Esc or the close
 *   button.
 *
 * - GTWVT, GTSDL3 and GTGLFW show the message box only when the delay of
 *   Alert() is omitted or below `0.01` seconds. A timed Alert() keeps the
 *   text box.
 * - GTXWC shows the message box for every Alert(). With a delay the box
 *   closes after that time and returns the number of the highlighted
 *   button.
 * - GTANSI has no window. It keeps the text box and the call does
 *   nothing.
 *
 * $NOTES$
 * The message box follows the rules of GtMsgBox() for each driver. In
 * GTXWC an item of `aOptions` that is not a string or is an empty string
 * makes Alert() return 0 without showing anything. GTGLFW on Linux uses
 * the question dialog program of the desktop, and on other systems
 * Alert() returns 0 at once while the setting is on.
 *
 * GtSetAlertMsgBox() needs a screen driver. Without one it raises error
 * 1901. `lOn` that is missing or not a logical value raises argument error
 * 1102, also without a screen driver.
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
 * GtIsAlertMsgBox(), Alert(), GtMsgBox(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsAlertMsgBox()

   s_Check( 'Off when the program starts     ', lOld, .F. )

   s_Check( 'GtSetAlertMsgBox() gives NIL    ', GtSetAlertMsgBox( .T. ), NIL )
   s_Check( 'On with a window                ', GtIsAlertMsgBox(), GtIsGraphic() )

   GtSetAlertMsgBox( .F. )
   s_Check( 'Off again                       ', GtIsAlertMsgBox(), .F. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetAlertMsgBox() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetAlertMsgBox( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetAlertMsgBox( 1 ) } ), 1102 )
   s_Check( 'An error keeps the setting      ', GtIsAlertMsgBox(), .F. )

   // no Alert() is called here, so no box opens
   GtSetAlertMsgBox( lOld )
   s_Check( 'Setting restored                ', GtIsAlertMsgBox(), lOld )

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
