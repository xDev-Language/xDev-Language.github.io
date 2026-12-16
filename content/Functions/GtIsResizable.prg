/*
 * $DOC$
 * $NAME$
 * GtIsResizable()
 *
 * $ONELINER$
 * Check whether the user can change the size of the window
 *
 * $SYNTAX$
 * GtIsResizable() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the user can change the size of the window, `.F.` when the
 * size is fixed or the driver has no window.
 *
 * $DESCRIPTION$
 * GtIsResizable() gives the state set with GtSetResizable(). The driver
 * keeps the state itself, so the result follows GtSetResizable() at once.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW start with `.T.`. GTWVT keeps the
 *   state also before its window opens.
 * - GTANSI has no window and returns `.F.`.
 *
 * $NOTES$
 * GtIsResizable() only reads the state. An argument given to it is
 * ignored.
 *
 * GtIsResizable() needs a screen driver. Without one it raises an error.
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
 * GtSetResizable(), GtIsBordered(), GtIsAlwaysOnTop(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsResizable()

   s_Check( 'GtIsResizable() is logical      ', ValType( lOld ), "L" )
   s_Check( 'At start .T. only with a window ', lOld, GtIsGraphic() )

   GtSetResizable( .F. )
   s_Check( 'After GtSetResizable( .F. )     ', GtIsResizable(), .F. )

   GtSetResizable( .T. )
   s_Check( 'After GtSetResizable( .T. )     ', GtIsResizable(), GtIsGraphic() )

   GtSetResizable( lOld )
   s_Check( 'State restored                  ', GtIsResizable(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
