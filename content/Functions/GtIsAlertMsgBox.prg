/*
 * $DOC$
 * $NAME$
 * GtIsAlertMsgBox()
 *
 * $ONELINER$
 * Check whether Alert() shows a message box in place of its text box
 *
 * $SYNTAX$
 * GtIsAlertMsgBox() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when Alert() shows the message box of the driver, `.F.` when it
 * shows its text box or the driver has no window.
 *
 * $DESCRIPTION$
 * GtIsAlertMsgBox() gives the current setting. GtSetAlertMsgBox() changes
 * it. The setting is off when the program starts.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW return the setting they keep.
 * - GTANSI has no window and returns `.F.`.
 *
 * $NOTES$
 * A setting that is on does not mean that every Alert() shows the message
 * box. GTWVT, GTSDL3 and GTGLFW keep the text box for an Alert() with a
 * delay of `0.01` seconds or more.
 *
 * GtIsAlertMsgBox() only reads the setting. An argument given to it is
 * ignored.
 *
 * GtIsAlertMsgBox() needs a screen driver. Without one it raises error
 * 1901.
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
 * GtSetAlertMsgBox(), Alert(), GtMsgBox(), GtIsGraphic()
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

   s_Check( 'GtIsAlertMsgBox() is logical    ', ValType( lOld ), "L" )
   s_Check( 'Off when the program starts     ', lOld, .F. )

   GtSetAlertMsgBox( .T. )
   s_Check( 'After GtSetAlertMsgBox( .T. )   ', GtIsAlertMsgBox(), GtIsGraphic() )

   // an argument does not change the setting
   s_Check( 'Argument ignored                ', GtIsAlertMsgBox( .F. ), GtIsGraphic() )
   s_Check( 'Setting still the same          ', GtIsAlertMsgBox(), GtIsGraphic() )

   GtSetAlertMsgBox( .F. )
   s_Check( 'After GtSetAlertMsgBox( .F. )   ', GtIsAlertMsgBox(), .F. )

   // no Alert() is called here, so no box opens
   GtSetAlertMsgBox( lOld )
   s_Check( 'Setting restored                ', GtIsAlertMsgBox(), lOld )

   // wait for a key before the window closes
   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
