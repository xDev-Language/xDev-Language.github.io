/*
 * $DOC$
 * $NAME$
 * GtIsMinimized()
 *
 * $ONELINER$
 * Check whether the window is minimized
 *
 * $SYNTAX$
 * GtIsMinimized() --> lMinimized
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the window of the program is minimized, `.F.` when it is not
 * or when the driver has no window.
 *
 * $DESCRIPTION$
 * GtIsMinimized() gives the current state of the window. The state changes
 * with GtSetMinimized() and also when the user minimizes the window or
 * brings it back.
 *
 * - GTWVT, GTSDL3 and GTGLFW ask the window for its state. GTWVT returns
 *   `.F.` before its window opens.
 * - GTXWC reads the state the window manager gave the window.
 * - GTANSI has no window and returns `.F.`.
 *
 * $NOTES$
 * With GTXWC the window manager makes a change in its own time. Right after
 * GtSetMinimized() the old state can still come back, so the example waits
 * half a second before it checks.
 *
 * GtIsMinimized() needs a screen driver. Without one it raises an error.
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
 * GtSetMinimized(), GtIsMaximized(), GtIsFullScreen(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'Logical result', ValType( GtIsMinimized() ), "L" )
   s_Check( 'Window shown', GtIsMinimized(), .F. )

   IF GtIsGraphic()
      GtSetMinimized( .T. )
      Inkey( 0.5 )
      s_Check( 'Minimized', GtIsMinimized(), .T. )

      // the window comes back
      GtSetMinimized( .F. )
      Inkey( 0.5 )
      s_Check( 'Shown again', GtIsMinimized(), .F. )
   ENDIF

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
