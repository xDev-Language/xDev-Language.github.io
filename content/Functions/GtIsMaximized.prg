/*
 * $DOC$
 * $NAME$
 * GtIsMaximized()
 *
 * $ONELINER$
 * Check whether the window is maximized
 *
 * $SYNTAX$
 * GtIsMaximized() --> lMaximized
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the window of the program is maximized, `.F.` when it is not
 * or when the driver has no window.
 *
 * $DESCRIPTION$
 * GtIsMaximized() gives the current state of the window. The state changes
 * with GtSetMaximized() and also when the user maximizes the window or
 * gives it its size back with the buttons of its frame.
 *
 * - GTWVT returns the state it keeps for its window. Before the window
 *   opens, this is the state set with GtSetMaximized().
 * - GTSDL3 and GTGLFW ask the window for its state.
 * - GTXWC asks the window manager. The window counts as maximized only
 *   when it is maximized both across and down.
 * - GTANSI has no window and returns `.F.`.
 *
 * $NOTES$
 * With GTXWC the window manager makes a change in its own time. Right after
 * GtSetMaximized() the old state can still come back, so the example waits
 * half a second before it checks.
 *
 * GtIsMaximized() needs a screen driver. Without one it raises an error.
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
 * GtSetMaximized(), GtIsMinimized(), GtIsFullScreen(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'Logical result', ValType( GtIsMaximized() ), "L" )

   IF GtIsGraphic()
      GtSetMaximized( .T. )
      Inkey( 0.5 )
      s_Check( 'Maximized', GtIsMaximized(), .T. )

      // back to the normal size
      GtSetMaximized( .F. )
      Inkey( 0.5 )
      s_Check( 'Normal size again', GtIsMaximized(), .F. )
   ELSE
      s_Check( 'Text terminal', GtIsMaximized(), .F. )
   ENDIF

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
