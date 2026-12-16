/*
 * $DOC$
 * $NAME$
 * GtIsAlwaysOnTop()
 *
 * $ONELINER$
 * Check whether the window stays above other windows
 *
 * $SYNTAX$
 * GtIsAlwaysOnTop() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the window stays above the windows of other programs, `.F.`
 * when it is in the normal order or the driver has no window.
 *
 * $DESCRIPTION$
 * GtIsAlwaysOnTop() reads the state from the window itself, not from a
 * copy kept by the driver. GtSetAlwaysOnTop() changes it.
 *
 * - GTWVT, GTSDL3 and GTGLFW read the state of their window. GTWVT
 *   returns `.F.` before its window opens.
 * - GTXWC reads the state the window manager reports. It changes a moment
 *   after GtSetAlwaysOnTop(), so a call right after it can still return
 *   the old state.
 * - GTANSI has no window and returns `.F.`.
 *
 * A window starts in the normal order.
 *
 * $NOTES$
 * GtIsAlwaysOnTop() only reads the state. An argument given to it is
 * ignored.
 *
 * GtIsAlwaysOnTop() needs a screen driver. Without one it raises an error.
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
 * GtSetAlwaysOnTop(), GtIsBordered(), GtIsResizable(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsAlwaysOnTop()

   s_Check( 'GtIsAlwaysOnTop() is logical    ', ValType( lOld ), "L" )
   s_Check( 'Text driver gives .F.           ', IIF( GtIsGraphic(), .F., lOld ), .F. )

   GtSetAlwaysOnTop( .T. )
   Inkey( 0.5 )
   s_Check( 'After GtSetAlwaysOnTop( .T. )   ', ValType( GtIsAlwaysOnTop() ), "L" )

   GtSetAlwaysOnTop( lOld )
   Inkey( 0.5 )
   s_Check( 'State restored                  ', GtIsAlwaysOnTop(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
