/*
 * $DOC$
 * $NAME$
 * GtIsResizeStep()
 *
 * $ONELINER$
 * Check whether the size of the window follows whole cells
 *
 * $SYNTAX$
 * GtIsResizeStep() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the window takes a size of whole cells after the user
 * changed it, `.F.` when it keeps any size or the driver has no window.
 *
 * $DESCRIPTION$
 * GtIsResizeStep() gives the state set with GtSetResizeStep(). The driver
 * keeps the state itself, so the result follows GtSetResizeStep() at
 * once.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW start with `.T.`. GTWVT keeps the
 *   state also before its window opens.
 * - GTANSI has no window and returns `.F.`.
 *
 * $NOTES$
 * GtIsResizeStep() only reads the state. An argument given to it is
 * ignored.
 *
 * GtIsResizeStep() needs a screen driver. Without one it raises error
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
 * GtSetResizeStep(), GtIsResizeFont(), GtIsResizable(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsResizeStep()

   s_Check( 'GtIsResizeStep() is logical     ', ValType( lOld ), "L" )
   s_Check( 'At start .T. only with a window ', lOld, GtIsGraphic() )

   GtSetResizeStep( .F. )
   s_Check( 'After GtSetResizeStep( .F. )    ', GtIsResizeStep(), .F. )

   GtSetResizeStep( .T. )
   s_Check( 'After GtSetResizeStep( .T. )    ', GtIsResizeStep(), GtIsGraphic() )

   s_Check( 'An argument changes nothing     ', GtIsResizeStep( .F. ), GtIsGraphic() )

   GtSetResizeStep( lOld )
   s_Check( 'State restored                  ', GtIsResizeStep(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
