/*
 * $DOC$
 * $NAME$
 * GtIsAltEnter()
 *
 * $ONELINER$
 * Check whether Alt+Enter switches the full screen
 *
 * $SYNTAX$
 * GtIsAltEnter() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the user switches the full screen of the window on and off
 * with Alt+Enter, `.F.` when Alt+Enter is an ordinary key for the program
 * or the driver has no window.
 *
 * $DESCRIPTION$
 * GtIsAltEnter() gives the current setting. GtSetAltEnter() changes it.
 * The setting is off when the program starts.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW return the setting they keep.
 * - GTANSI has no window and returns `.F.`.
 *
 * $NOTES$
 * GtIsAltEnter() tells only whether the key combination works.
 * GtIsFullScreen() tells whether the window is in full screen.
 *
 * GtIsAltEnter() only reads the setting. An argument given to it is
 * ignored.
 *
 * GtIsAltEnter() needs a screen driver. Without one it raises an error.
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
 * GtSetAltEnter(), GtIsFullScreen(), GtSetFullScreen(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsAltEnter()

   s_Check( 'GtIsAltEnter() is logical       ', ValType( lOld ), "L" )
   s_Check( 'Text driver gives .F.           ', IIF( GtIsGraphic(), .F., lOld ), .F. )

   GtSetAltEnter( .T. )
   s_Check( 'After GtSetAltEnter( .T. )      ', GtIsAltEnter(), GtIsGraphic() )

   GtSetAltEnter( .F. )
   s_Check( 'After GtSetAltEnter( .F. )      ', GtIsAltEnter(), .F. )

   GtSetAltEnter( lOld )
   s_Check( 'Setting restored                ', GtIsAltEnter(), lOld )

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
