/*
 * $DOC$
 * $NAME$
 * GtIsInsert()
 *
 * $ONELINER$
 * Check whether the Insert key is switched on
 *
 * $SYNTAX$
 * GtIsInsert() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the Insert key is switched on, `.F.` when it is off or when
 * the screen driver does not report it.
 *
 * $DESCRIPTION$
 * GtIsInsert() asks the screen driver for the state of the keyboard at
 * the moment of the call. xDev keeps no copy of the state, so every call
 * asks the driver again.
 *
 * The result is the same as bit 8 of KbdStat() and as KSetIns() called
 * without an argument.
 *
 * - GTWVT reports the state that Windows keeps for the Insert key. It
 *   changes with every press of Insert.
 * - GTXWC, GTSDL3, GTGLFW and GTANSI do not report Insert and return
 *   `.F.`.
 *
 * The state of the key is not the insert mode of READ. ReadInsert() and
 * Set( _SET_INSERT ) keep their own flag, which READ switches when it gets
 * K_INS. GtIsInsert() does not read that flag, and the flag does not
 * follow the key.
 *
 * $NOTES$
 * GtIsInsert() needs a screen driver. Without one it raises error 1901.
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
 * GtSetInsert(), GtIsCapsLock(), GtIsNumLock(), KSetIns(), KbdStat()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // GtIsInsert() only reads the state, Insert stays as the user left it
   LOCAL lIns := GtIsInsert()

   s_Check( 'GtIsInsert() is a logical value            ', ValType( lIns ), "L" )
   s_Check( 'GtIsInsert() is bit 8 of KbdStat()         ', GtIsInsert(), IsBit( KbdStat(), 8 ) )
   s_Check( 'GtIsInsert() is the same as KSetIns()      ', GtIsInsert(), KSetIns() )
   s_Check( 'Insert has not changed                     ', GtIsInsert(), lIns )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
