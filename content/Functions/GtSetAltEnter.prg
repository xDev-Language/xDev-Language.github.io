/*
 * $DOC$
 * $NAME$
 * GtSetAltEnter()
 *
 * $ONELINER$
 * Set whether Alt+Enter switches the full screen
 *
 * $SYNTAX$
 * GtSetAltEnter( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` lets the user switch the full screen with Alt+Enter, `.F.`
 * makes Alt+Enter an ordinary key again.
 *
 * $RETURNS$
 * NIL. The previous setting is not returned, read it with GtIsAltEnter()
 * before the call.
 *
 * $DESCRIPTION$
 * After GtSetAltEnter( .T. ) each Alt+Enter switches the window into full
 * screen, the next one switches it back, as GtSetFullScreen() does. The
 * key press is used by the driver and does not reach the program.
 *
 * After GtSetAltEnter( .F. ) Alt+Enter goes to the program as any other
 * key. This is the setting a program starts with.
 *
 * - GTWVT reacts to Enter and to Enter of the numeric keypad while Alt is
 *   held.
 * - GTXWC reacts to Enter and to Enter of the numeric keypad when Alt is
 *   the only key held with it.
 * - GTSDL3 reacts to the main Enter key with Alt and without Ctrl. A key
 *   held down switches only once.
 * - GTGLFW reacts to the main Enter key with Alt. A key held down switches
 *   only once.
 * - GTANSI has no window and ignores the setting.
 *
 * $NOTES$
 * GtIsFullScreen() tells whether the window is in full screen after the
 * user has pressed Alt+Enter.
 *
 * GtSetAltEnter() needs a screen driver. Without one it raises an error.
 * `lOn` that is missing or not a logical value raises argument error 1102.
 *
 * The example deliberately calls the function with invalid arguments.
 * These calls must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues. A missing or different error fails
 * the check labelled 'error 1102'.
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
 * GtIsAltEnter(), GtSetFullScreen(), GtIsFullScreen(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsAltEnter()

   s_Check( 'GtSetAltEnter() is NIL          ', GtSetAltEnter( .T. ), NIL )
   s_Check( 'Alt+Enter on                    ', GtIsAltEnter(), GtIsGraphic() )

   GtSetAltEnter( .F. )
   s_Check( 'Alt+Enter off                   ', GtIsAltEnter(), .F. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetAltEnter() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetAltEnter( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetAltEnter( 1 ) } ), 1102 )

   GtSetAltEnter( lOld )
   s_Check( 'Setting restored                ', GtIsAltEnter(), lOld )

   Inkey( 0 )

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
