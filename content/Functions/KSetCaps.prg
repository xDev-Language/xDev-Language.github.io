/*
 * $DOC$
 * $NAME$
 * KSetCaps()
 *
 * $ONELINER$
 * Query or change the state of Caps Lock
 *
 * $SYNTAX$
 * KSetCaps( [lNewSwitch] ) --> lOldSwitch
 *
 * $ARGUMENTS$
 * `lNewSwitch` .T. turns Caps Lock on, .F. turns it off. Without the argument the state does not
 * change.
 *
 * $RETURNS$
 * The state of Caps Lock before the call: .T. on, .F. off.
 *
 * $DESCRIPTION$
 * KSetCaps() asks the GT for the state of Caps Lock. With `lNewSwitch` it also sets the state.
 * The result is the same as bit 7 of KbdStat() and as GtIsCapsLock().
 *
 * Keep the returned value and pass it back later to restore the state of the user.
 *
 * A GT that can change Caps Lock changes the real state of the keyboard. The light of the key
 * follows, and other programs see the new state too.
 *
 * - GTWVT reads the state that Windows keeps for the window of the program. When the state
 *   differs from `lNewSwitch`, it sends a press and a release of the Caps Lock key to the system.
 * - GTXWC reads the locked state of the keyboard of the display. It locks or unlocks Caps Lock at
 *   once, without a key press.
 * - GTSDL3 reports the state as its window sees it. It does not change the state.
 * - GTGLFW knows the state only from the last key or mouse button event of its window. Before the
 *   first one, and after the window loses the focus, it gives .F. It does not change the state.
 * - GTANSI does not report the lock keys. It gives .F. and does not change the state.
 *
 * $NOTES$
 * KSetCaps() needs a GT. Without one it raises error 1901. A `lNewSwitch` other than a logical
 * value or NIL raises argument error 1102. A GT that cannot change Caps Lock ignores `lNewSwitch`
 * and only returns the state.
 *
 * With GTWVT, Windows handles the key press later. KSetCaps() can return the old state until the
 * driver has processed its events, for example in Inkey(). A second change made before that reads
 * the old state and can leave Caps Lock in the wrong state.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * KSetCaps() is a logical value    OK
 * KSetCaps( lOld ) gives lOld      OK
 * KSetCaps() is bit 7 of KbdStat() OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * KSetIns(), KSetNum(), KSetScroll(), KbdStat(), GtIsCapsLock(), GtSetCapsLock()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := KSetCaps()

   Check( 'KSetCaps() is a logical value    ', ValType( lOld ), "L" )
   Check( 'KSetCaps( lOld ) gives lOld      ', KSetCaps( lOld ), lOld )
   Check( 'KSetCaps() is bit 7 of KbdStat() ', KSetCaps(), IsBit( KbdStat(), 7 ) )

   /* Caps Lock on for typing a code, then the state of the user again */
   lOld := KSetCaps( .T. )
   QOut( "" )
   QOut( "Caps Lock is on for 3 seconds" )
   Inkey( 3 )
   KSetCaps( lOld )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
