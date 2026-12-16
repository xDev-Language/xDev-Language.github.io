/*
 * $DOC$
 * $NAME$
 * GtSetInsert()
 *
 * $ONELINER$
 * Switch the Insert key on or off
 *
 * $SYNTAX$
 * GtSetInsert( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` switches the Insert key on, `.F.` switches it off.
 *
 * $RETURNS$
 * NIL. The function does not return the old state. Read it with
 * GtIsInsert() before the call.
 *
 * $DESCRIPTION$
 * GtSetInsert() reads the state of the keyboard from the screen driver,
 * changes the bit of Insert and gives the state back to the driver. The
 * lock keys stay as they are.
 *
 * - GTWVT sends a press of the Insert key to the system when the state
 *   differs from `lOn`. Windows handles the press later, so GtIsInsert()
 *   can return the old state until the driver has processed its events,
 *   for example in Inkey(). The press goes to the window that has the
 *   focus. When it is the window of the program, K_INS comes into the
 *   keyboard buffer like a key the user pressed.
 * - GTXWC, GTSDL3, GTGLFW and GTANSI do not change Insert. GtIsInsert()
 *   stays `.F.`.
 *
 * GtSetInsert() does not change the insert mode of READ. ReadInsert() and
 * Set( _SET_INSERT ) keep their own flag. A READ that takes the K_INS sent
 * by GTWVT switches that flag as for a key of the user, so take the key
 * out of the buffer with Inkey() before a READ.
 *
 * KSetIns( lOn ) changes Insert the same way and returns the old state.
 *
 * $NOTES$
 * With GTWVT let the driver process its events between two calls, for
 * example with Inkey( 0.5 ). A second call made before that reads the old
 * state and can leave Insert in the wrong state.
 *
 * `lOn` that is missing or not a logical value raises argument error
 * 1102. Without a screen driver GtSetInsert() raises error 1901.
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
 * GtIsInsert(), GtSetCapsLock(), GtSetNumLock(), KSetIns()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsInsert()
   LOCAL lRead := ReadInsert()

   s_Check( 'GtSetInsert( lOld ) returns NIL            ', GtSetInsert( lOld ), NIL )
   s_Check( 'The same state leaves Insert as it was     ', GtIsInsert(), lOld )

   // Switch Insert over. Drivers that cannot change it keep the old state.
   // Inkey() lets the driver process the change and takes out the K_INS
   // that GTWVT puts into the keyboard buffer.
   GtSetInsert( ! lOld )
   Inkey( 0.5 )
   s_Check( 'GtIsInsert() is bit 8 of KbdStat()         ', GtIsInsert(), IsBit( KbdStat(), 8 ) )
   s_Check( 'ReadInsert() does not change               ', ReadInsert(), lRead )

   // Give the user the state of the start back
   GtSetInsert( lOld )
   Inkey( 0.5 )
   s_Check( 'Insert is back as it was                   ', GtIsInsert(), lOld )

   s_Check( 'Expected argument error: no argument       ', s_ErrorCode( {|| GtSetInsert() } ), 1102 )
   s_Check( 'Expected argument error: a number          ', s_ErrorCode( {|| GtSetInsert( 0 ) } ), 1102 )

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
