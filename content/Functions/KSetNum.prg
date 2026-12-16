/*
 * $DOC$
 * $NAME$
 * KSetNum()
 *
 * $ONELINER$
 * Query or change the state of Num Lock
 *
 * $SYNTAX$
 * KSetNum( [lNewSwitch] ) --> lOldSwitch
 *
 * $ARGUMENTS$
 * `lNewSwitch` .T. turns Num Lock on, .F. turns it off. Without the argument the state does not
 * change.
 *
 * $RETURNS$
 * The state of Num Lock before the call: .T. on, .F. off.
 *
 * $DESCRIPTION$
 * KSetNum() reads the state of Num Lock from the GT. With `lNewSwitch` it also asks the GT to set
 * the state, for example on, so that the numeric keypad types digits. A GT that can change Num
 * Lock changes the real state of the keyboard. The light of the key follows, and other programs
 * see the new state too.
 *
 * Keep the returned value and pass it back later to restore the state of the user.
 *
 * $NOTES$
 * KSetNum() needs a GT. Without one it raises error 1901. `lNewSwitch` that is not a logical value
 * raises argument error 1102. NIL is the same as no argument.
 *
 * The GTs handle Num Lock in different ways:
 *
 * - GTWVT reads the state that Windows keeps for the window of the program. It changes the state
 *   by sending a press of the Num Lock key to the system. Windows handles the press later, so the
 *   new state shows only after the GT has processed its events, for example in Inkey().
 * - GTXWC reads the locked state of the keyboard of the display. It locks or unlocks Num Lock
 *   there at once.
 * - GTSDL3 reports the state as its window sees it. It does not change the state.
 * - GTGLFW knows the state only from the last key or mouse button event of its window. Before the
 *   first one, and after the window loses the focus, it gives .F. It does not change the state.
 * - GTANSI neither reports nor changes the lock keys. It gives .F.
 *
 * A GT that cannot change Num Lock ignores `lNewSwitch`. KSetNum() still returns the old state.
 *
 * With GTWVT let the GT process its events between two calls that change Num Lock, for example
 * with Inkey( 0.5 ). A second call made before that reads the old state and can leave Num Lock in
 * the wrong state.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * KSetNum() is a logical value     OK
 * KSetNum( lOld ) gives lOld       OK
 * KSetNum() is bit 6 of KbdStat()  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * KSetCaps(), KSetIns(), KSetScroll(), KbdStat(), GtIsNumLock(), GtSetNumLock()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := KSetNum()

   Check( 'KSetNum() is a logical value     ', ValType( lOld ), "L" )
   Check( 'KSetNum( lOld ) gives lOld       ', KSetNum( lOld ), lOld )
   Check( 'KSetNum() is bit 6 of KbdStat()  ', KSetNum(), IsBit( KbdStat(), 6 ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
