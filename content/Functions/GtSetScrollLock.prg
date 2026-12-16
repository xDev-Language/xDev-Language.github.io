/*
 * $DOC$
 * $NAME$
 * GtSetScrollLock()
 *
 * $ONELINER$
 * Switch Scroll Lock on or off
 *
 * $SYNTAX$
 * GtSetScrollLock( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` turns Scroll Lock on, `.F.` turns it off. The argument is
 * required.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetScrollLock() reads the state of the keyboard from the screen
 * driver, changes the Scroll Lock bit and gives the state back to the
 * driver. Scroll Lock belongs to the keyboard, not to the window, so the
 * change is seen by the other programs too. Keep the result of
 * GtIsScrollLock() before the change and pass it back later to restore
 * the state of the user.
 *
 * Only some drivers can switch Scroll Lock:
 *
 * - GTWVT presses and releases the Scroll Lock key for the program, the
 *   same as the user would, when the state differs from `lOn`.
 * - GTXWC sets the lock on the display. It can do it only when the
 *   keyboard map of the display has a modifier for Scroll Lock. Without
 *   one nothing changes.
 * - GTSDL3, GTGLFW and GTANSI do not change Scroll Lock. The call does
 *   nothing.
 *
 * $NOTES$
 * GTWVT reports Scroll Lock as it was at the last keyboard event the
 * window has read. GtIsScrollLock() called at once after
 * GtSetScrollLock() can still return the old state.
 *
 * `lOn` that is missing or not a logical value raises argument error
 * 1102. This check comes first, so it happens also without a screen
 * driver. With a valid `lOn` and no screen driver GtSetScrollLock()
 * raises error 1901.
 *
 * The example sets the state it has just read, so the Scroll Lock of the
 * user does not change. It also calls the function with invalid
 * arguments on purpose. These calls must raise argument error 1102.
 * s_ErrorCode() catches the error so that the example continues.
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
 * GtIsScrollLock(), KSetScroll(), KbdStat()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsScrollLock()

   s_Check( 'GtIsScrollLock() is a logical value        ', ValType( lOld ), "L" )

   // Set the state that was read, the state of the user stays as it was
   s_Check( 'GtSetScrollLock( lOld ) returns NIL         ', GtSetScrollLock( lOld ), NIL )
   s_Check( 'GtIsScrollLock() is still a logical value  ', ValType( GtIsScrollLock() ), "L" )

   s_Check( 'Expected argument error: missing lOn       ', s_ErrorCode( {|| GtSetScrollLock() } ), 1102 )
   s_Check( 'Expected argument error: NIL               ', s_ErrorCode( {|| GtSetScrollLock( NIL ) } ), 1102 )
   s_Check( 'Expected argument error: number            ', s_ErrorCode( {|| GtSetScrollLock( 1 ) } ), 1102 )
   s_Check( 'Expected argument error: string            ', s_ErrorCode( {|| GtSetScrollLock( "Y" ) } ), 1102 )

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
