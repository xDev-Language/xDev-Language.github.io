/*
 * $DOC$
 * $NAME$
 * KSetIns()
 *
 * $ONELINER$
 * Query or change the state of Insert
 *
 * $SYNTAX$
 * KSetIns( [lNewSwitch] ) --> lOldSwitch
 *
 * $ARGUMENTS$
 * `lNewSwitch` .T. turns Insert on, .F. turns it off. Without the argument the state does not
 * change.
 *
 * $RETURNS$
 * The state of Insert before the call: .T. on, .F. off.
 *
 * $DESCRIPTION$
 * KSetIns() asks the GT for the state of the Insert key. With `lNewSwitch` it also sets the state.
 * xDev keeps no flag of its own, so every call asks the GT again.
 *
 * Keep the returned value and pass it back later to restore the state of the user.
 *
 * - GTWVT reports the state that Windows keeps for the Insert key. It changes with every press of
 *   Insert. To set the state GTWVT sends a press of the Insert key to the system.
 * - GTXWC, GTSDL3, GTGLFW and GTANSI do not report Insert and give .F. They do not change it.
 *
 * The state of the key is not the insert mode of READ. ReadInsert() and Set( _SET_INSERT ) keep
 * their own flag. KSetIns() does not read or change that flag.
 *
 * $NOTES$
 * KSetIns() needs a GT. Without one it raises error 1901. `lNewSwitch` that is not NIL and not a
 * logical value raises argument error 1102.
 *
 * With GTWVT the new state is seen only after the driver has processed its events, for example in
 * Inkey(). Until then KSetIns() and KbdStat() can give the old state. Let the driver process its
 * events between two calls that change Insert, or the second call can leave Insert in the wrong
 * state. The press goes to the window that has the focus. When it is the window of the program,
 * K_INS comes into the keyboard buffer like a key the user pressed. A READ that gets it switches
 * its insert mode.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * KSetIns() is a logical value     OK
 * KSetIns( lOld ) gives lOld       OK
 * KSetIns() is bit 8 of KbdStat()  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * KSetCaps(), KSetNum(), KSetScroll(), KbdStat(), GtIsInsert(), GtSetInsert()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := KSetIns()

   Check( 'KSetIns() is a logical value     ', ValType( lOld ), "L" )
   Check( 'KSetIns( lOld ) gives lOld       ', KSetIns( lOld ), lOld )
   Check( 'KSetIns() is bit 8 of KbdStat()  ', KSetIns(), IsBit( KbdStat(), 8 ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
