/*
 * $DOC$
 * $NAME$
 * GtSetCapsLock()
 *
 * $ONELINER$
 * Switch Caps Lock on or off
 *
 * $SYNTAX$
 * GtSetCapsLock( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` switches Caps Lock on, `.F.` switches it off.
 *
 * $RETURNS$
 * NIL. The function does not return the old state. Read it with
 * GtIsCapsLock() before the call.
 *
 * $DESCRIPTION$
 * GtSetCapsLock() reads the state of the keyboard from the screen driver,
 * changes the bit of Caps Lock and gives the state back to the driver.
 * Num Lock and Scroll Lock stay as they are.
 *
 * A driver that can change Caps Lock changes the real state of the
 * keyboard. The light of the key follows, and other programs see the new
 * state too. xDev keeps no flag of its own. A program that switches Caps
 * Lock gives the user the old state back before it ends.
 *
 * - GTWVT sends a press of the Caps Lock key to the system when the state
 *   differs from `lOn`. Windows handles the press later, so GtIsCapsLock()
 *   can return the old state until the driver has processed its events,
 *   for example in Inkey().
 * - GTXWC locks or unlocks Caps Lock on the keyboard of the display at
 *   once.
 * - GTSDL3 and GTGLFW report Caps Lock but do not change it.
 * - GTANSI neither reports nor changes it.
 *
 * KSetCaps( lOn ) changes Caps Lock the same way and returns the old
 * state.
 *
 * $NOTES$
 * With GTWVT let the driver process its events between two calls, for
 * example with Inkey( 0.5 ). A second call made before that reads the old
 * state and can leave Caps Lock in the wrong state.
 *
 * `lOn` that is missing or not a logical value raises argument error
 * 1102. Without a screen driver GtSetCapsLock() raises error 1901.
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
 * GtIsCapsLock(), GtSetNumLock(), GtSetInsert(), KSetCaps()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsCapsLock()

   s_Check( 'GtSetCapsLock( lOld ) returns NIL          ', GtSetCapsLock( lOld ), NIL )
   s_Check( 'The same state leaves Caps Lock as it was  ', GtIsCapsLock(), lOld )

   // Switch Caps Lock over. Drivers that cannot change it keep the old state.
   // Inkey() lets the driver process the change.
   GtSetCapsLock( ! lOld )
   Inkey( 0.5 )
   s_Check( 'GtIsCapsLock() is bit 7 of KbdStat()       ', GtIsCapsLock(), IsBit( KbdStat(), 7 ) )

   // Give the user the state of the start back
   GtSetCapsLock( lOld )
   Inkey( 0.5 )
   s_Check( 'Caps Lock is back as it was                ', GtIsCapsLock(), lOld )

   s_Check( 'Expected argument error: no argument       ', s_ErrorCode( {|| GtSetCapsLock() } ), 1102 )
   s_Check( 'Expected argument error: a number          ', s_ErrorCode( {|| GtSetCapsLock( 1 ) } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
