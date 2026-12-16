/*
 * $DOC$
 * $NAME$
 * GtIsFullScreen()
 *
 * $ONELINER$
 * Check whether the window fills the whole screen
 *
 * $SYNTAX$
 * GtIsFullScreen() --> lFullScreen
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the window of the program is in full screen, `.F.` when it is
 * not or when the driver has no window.
 *
 * $DESCRIPTION$
 * In full screen the window covers the whole screen without its frame and
 * title. GtIsFullScreen() gives the current state. The state changes with
 * GtSetFullScreen() and, after GtSetAltEnter( .T. ), when the user presses
 * Alt+Enter.
 *
 * - GTWVT and GTGLFW return the state they keep for the window. Before the
 *   GTWVT window opens, this is the state set with GtSetFullScreen().
 * - GTSDL3 asks the window for its state.
 * - GTXWC asks the window manager.
 * - GTANSI has no window and returns `.F.`.
 *
 * $NOTES$
 * With GTXWC the window manager makes a change in its own time. Right after
 * GtSetFullScreen() the old state can still come back, so the example waits
 * half a second before it checks.
 *
 * GtIsFullScreen() needs a screen driver. Without one it raises an error.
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
 * GtSetFullScreen(), GtIsMaximized(), GtIsMinimized(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'Logical result', ValType( GtIsFullScreen() ), "L" )
   s_Check( 'Window at start', GtIsFullScreen(), .F. )

   IF GtIsGraphic()
      GtSetFullScreen( .T. )
      Inkey( 0.5 )
      s_Check( 'Full screen', GtIsFullScreen(), .T. )

      // the window gets its frame back
      GtSetFullScreen( .F. )
      Inkey( 0.5 )
      s_Check( 'Window again', GtIsFullScreen(), .F. )
   ENDIF

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
