/*
 * $DOC$
 * $NAME$
 * GtIsBordered()
 *
 * $ONELINER$
 * Check whether the window has a title bar and a frame
 *
 * $SYNTAX$
 * GtIsBordered() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the window has a title bar and a frame, `.F.` when it has
 * none or the driver has no window.
 *
 * $DESCRIPTION$
 * GtIsBordered() reads the state from the window itself, not from a copy
 * kept by the driver. GtSetBordered() changes it.
 *
 * - GTWVT returns `.T.` when its window has a title bar. Before the window
 *   opens it returns `.T.`, in full screen `.F.`.
 * - GTXWC returns `.T.` when the window manager reports a frame around the
 *   window. When the window manager reports nothing, it returns the state
 *   last asked with GtSetBordered(), `.T.` at start. The report changes a
 *   moment after GtSetBordered(), so a call right after it can still
 *   return the old state.
 * - GTSDL3 and GTGLFW read the state of their window.
 * - GTANSI has no window and returns `.F.`.
 *
 * $NOTES$
 * GtIsBordered() only reads the state. An argument given to it is
 * ignored.
 *
 * GtIsBordered() needs a screen driver. Without one it raises an error.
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
 * GtSetBordered(), GtIsResizable(), GtIsAlwaysOnTop(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsBordered()

   s_Check( 'GtIsBordered() is logical       ', ValType( lOld ), "L" )
   s_Check( 'Text driver gives .F.           ', IIF( GtIsGraphic(), .F., lOld ), .F. )

   GtSetBordered( ! lOld )
   Inkey( 0.5 )
   s_Check( 'After GtSetBordered( ! lOld )   ', ValType( GtIsBordered() ), "L" )

   GtSetBordered( lOld )
   Inkey( 0.5 )
   s_Check( 'State restored                  ', GtIsBordered(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
