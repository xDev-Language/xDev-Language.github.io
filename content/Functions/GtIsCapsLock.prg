/*
 * $DOC$
 * $NAME$
 * GtIsCapsLock()
 *
 * $ONELINER$
 * Check whether Caps Lock is on
 *
 * $SYNTAX$
 * GtIsCapsLock() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when Caps Lock is on, `.F.` when it is off or when the screen
 * driver does not report it.
 *
 * $DESCRIPTION$
 * GtIsCapsLock() asks the screen driver for the state of the keyboard at
 * the moment of the call. xDev keeps no copy of the state, so every call
 * asks the driver again.
 *
 * The result is the same as bit 7 of KbdStat() and as KSetCaps() called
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
 * GtIsCapsLock() needs a screen driver. Without one it raises error 1901.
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
 * GtSetCapsLock(), GtIsNumLock(), GtIsInsert(), KSetCaps(), KbdStat()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // GtIsCapsLock() only reads the state, Caps Lock stays as the user left it
   LOCAL lCaps := GtIsCapsLock()

   s_Check( 'GtIsCapsLock() is a logical value          ', ValType( lCaps ), "L" )
   s_Check( 'GtIsCapsLock() is bit 7 of KbdStat()       ', GtIsCapsLock(), IsBit( KbdStat(), 7 ) )
   s_Check( 'GtIsCapsLock() is the same as KSetCaps()   ', GtIsCapsLock(), KSetCaps() )
   s_Check( 'Caps Lock has not changed                  ', GtIsCapsLock(), lCaps )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
