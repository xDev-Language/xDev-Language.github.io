/*
 * $DOC$
 * $NAME$
 * GtSetNumLock()
 *
 * $ONELINER$
 * Switch Num Lock on or off
 *
 * $SYNTAX$
 * GtSetNumLock( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` switches Num Lock on, `.F.` switches it off.
 *
 * $RETURNS$
 * NIL. The function does not return the old state. Read it with
 * GtIsNumLock() before the call.
 *
 * $DESCRIPTION$
 * GtSetNumLock() reads the state of the keyboard from the screen driver,
 * changes the bit of Num Lock and gives the state back to the driver.
 * Caps Lock and Scroll Lock stay as they are.
 *
 * A driver that can change Num Lock changes the real state of the
 * keyboard. The light of the key follows, and other programs see the new
 * state too. xDev keeps no flag of its own. A program that switches Num
 * Lock gives the user the old state back before it ends.
 *
 * - GTWVT sends a press of the Num Lock key to the system when the state
 *   differs from `lOn`. Windows handles the press later, so GtIsNumLock()
 *   can return the old state until the driver has processed its events,
 *   for example in Inkey().
 * - GTXWC locks or unlocks Num Lock on the keyboard of the display at
 *   once.
 * - GTSDL3 and GTGLFW report Num Lock but do not change it.
 * - GTANSI neither reports nor changes it.
 *
 * KSetNum( lOn ) changes Num Lock the same way and returns the old state.
 *
 * $NOTES$
 * With GTWVT let the driver process its events between two calls, for
 * example with Inkey( 0.5 ). A second call made before that reads the old
 * state and can leave Num Lock in the wrong state.
 *
 * `lOn` that is missing or not a logical value raises argument error
 * 1102. Without a screen driver GtSetNumLock() raises error 1901.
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
 * GtIsNumLock(), GtSetCapsLock(), GtSetInsert(), KSetNum()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsNumLock()

   s_Check( 'GtSetNumLock( lOld ) returns NIL           ', GtSetNumLock( lOld ), NIL )
   s_Check( 'The same state leaves Num Lock as it was   ', GtIsNumLock(), lOld )

   // Switch Num Lock over. Drivers that cannot change it keep the old state.
   // Inkey() lets the driver process the change.
   GtSetNumLock( ! lOld )
   Inkey( 0.5 )
   s_Check( 'GtIsNumLock() is bit 6 of KbdStat()        ', GtIsNumLock(), IsBit( KbdStat(), 6 ) )

   // Give the user the state of the start back
   GtSetNumLock( lOld )
   Inkey( 0.5 )
   s_Check( 'Num Lock is back as it was                 ', GtIsNumLock(), lOld )

   s_Check( 'Expected argument error: no argument       ', s_ErrorCode( {|| GtSetNumLock() } ), 1102 )
   s_Check( 'Expected argument error: a string          ', s_ErrorCode( {|| GtSetNumLock( "ON" ) } ), 1102 )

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
