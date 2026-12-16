/*
 * $DOC$
 * $NAME$
 * GtIsNumLock()
 *
 * $ONELINER$
 * Check whether Num Lock is on
 *
 * $SYNTAX$
 * GtIsNumLock() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when Num Lock is on, `.F.` when it is off or when the screen
 * driver does not report it.
 *
 * $DESCRIPTION$
 * GtIsNumLock() asks the screen driver for the state of the keyboard at
 * the moment of the call. xDev keeps no copy of the state, so every call
 * asks the driver again.
 *
 * The result is the same as bit 6 of KbdStat() and as KSetNum() called
 * without an argument.
 *
 * - GTWVT reads the state that Windows keeps for the window of the program.
 * - GTXWC reads the locked state of the keyboard of the display.
 * - GTSDL3 reports the state as its window sees it.
 * - GTGLFW knows the state only from the last key or mouse button event of
 *   its window. Before the first one, and after the window loses the
 *   focus, it returns `.F.`.
 * - GTANSI does not report the lock keys and returns `.F.`.
 *
 * $NOTES$
 * GtIsNumLock() needs a screen driver. Without one it raises error 1901.
 * Arguments are ignored.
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
 * GtSetNumLock(), GtIsCapsLock(), GtIsInsert(), KSetNum(), KbdStat()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // GtIsNumLock() only reads the state, Num Lock stays as the user left it
   LOCAL lNum := GtIsNumLock()

   s_Check( 'GtIsNumLock() is a logical value           ', ValType( lNum ), "L" )
   s_Check( 'GtIsNumLock() is bit 6 of KbdStat()        ', GtIsNumLock(), IsBit( KbdStat(), 6 ) )
   s_Check( 'GtIsNumLock() is the same as KSetNum()     ', GtIsNumLock(), KSetNum() )
   s_Check( 'Num Lock has not changed                   ', GtIsNumLock(), lNum )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
