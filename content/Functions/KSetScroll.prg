/*
 * $DOC$
 * $NAME$
 * KSetScroll()
 *
 * $ONELINER$
 * Query or change the state of Scroll Lock
 *
 * $SYNTAX$
 * KSetScroll( [lNewSwitch] ) --> lOldSwitch
 *
 * $ARGUMENTS$
 * `lNewSwitch` .T. turns Scroll Lock on, .F. turns it off. Without the argument the state does not
 * change.
 *
 * $RETURNS$
 * The state of Scroll Lock before the call: .T. on, .F. off.
 *
 * $DESCRIPTION$
 * KSetScroll() asks the GT for the state of Scroll Lock. With `lNewSwitch` it also asks the GT to
 * set the state. Scroll Lock belongs to the keyboard, not to the window, so a change is seen by the
 * other programs too.
 *
 * Keep the returned value and pass it back later to restore the state of the user.
 *
 * What KSetScroll() can do depends on the GT:
 *
 * - GTWVT gives the state at the last keyboard event the window has read. When the state differs
 *   from `lNewSwitch`, it presses and releases the Scroll Lock key for the program, the same as the
 *   user would.
 * - GTXWC asks the display at the moment of the call and sets the lock on the display. It knows
 *   Scroll Lock only when the keyboard map of the display has a modifier for it. Without one it
 *   gives .F. and nothing changes.
 * - GTSDL3 gives the state at the last keyboard event the window has read. It does not change the
 *   state.
 * - GTGLFW and GTANSI do not report Scroll Lock. They give .F. and do not change it.
 *
 * $NOTES$
 * KSetScroll() needs a GT. Without one it raises error 1901 before it checks the argument.
 * `lNewSwitch` that is not a logical value or NIL raises argument error 1102. A GT that cannot
 * change Scroll Lock ignores `lNewSwitch` without an error.
 *
 * With GTWVT the new state is known only after the window has read the key press, for example in
 * Inkey(). KSetScroll() called at once after a change can still return the old state.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * KSetScroll() is a logical value  OK
 * KSetScroll( lOld ) gives lOld    OK
 * KSetScroll() is bit 5 of KbdStat() OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * KSetCaps(), KSetIns(), KSetNum(), KbdStat(), GtIsScrollLock(), GtSetScrollLock()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := KSetScroll()

   Check( 'KSetScroll() is a logical value  ', ValType( lOld ), "L" )
   Check( 'KSetScroll( lOld ) gives lOld    ', KSetScroll( lOld ), lOld )
   Check( 'KSetScroll() is bit 5 of KbdStat() ', KSetScroll(), IsBit( KbdStat(), 5 ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
