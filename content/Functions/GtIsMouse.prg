/*
 * $DOC$
 * $NAME$
 * GtIsMouse()
 *
 * $ONELINER$
 * Check whether the window takes the mouse
 *
 * $SYNTAX$
 * GtIsMouse() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the window reports the mouse to the program, `.F.` when the
 * mouse is switched off or the driver has no window.
 *
 * $DESCRIPTION$
 * GtIsMouse() gives the state set with GtSetMouse(). The driver keeps the
 * state itself, so the result follows GtSetMouse() at once.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW start with `.T.`. In these drivers
 *   MPresent() returns the same value as GtIsMouse().
 * - GTANSI has no window and returns `.F.`. Its MPresent() tells whether
 *   the terminal or the console reports the mouse, GtIsMouse() does not
 *   follow it.
 *
 * $NOTES$
 * GtIsMouse() is about the events of the mouse, not about the pointer.
 * MShow() and MHide() show and hide the pointer and do not change
 * GtIsMouse().
 *
 * GtIsMouse() only reads the state. An argument given to it is ignored.
 *
 * GtIsMouse() needs a screen driver. Without one it raises error 1901.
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
 * GtSetMouse(), GtIsSelectCopy(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsMouse()

   s_Check( 'GtIsMouse() is logical          ', ValType( lOld ), "L" )
   s_Check( 'At start .T. only with a window ', lOld, GtIsGraphic() )

   GtSetMouse( .F. )
   s_Check( 'After GtSetMouse( .F. )         ', GtIsMouse(), .F. )
   s_Check( 'MPresent() .F. with a window    ', IIF( GtIsGraphic(), MPresent(), .F. ), .F. )

   GtSetMouse( .T. )
   s_Check( 'After GtSetMouse( .T. )         ', GtIsMouse(), GtIsGraphic() )
   s_Check( 'MPresent() .T. with a window    ', IIF( GtIsGraphic(), MPresent(), .T. ), .T. )

   GtSetMouse( lOld )
   s_Check( 'State restored                  ', GtIsMouse(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
