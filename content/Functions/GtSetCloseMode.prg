/*
 * $DOC$
 * $NAME$
 * GtSetCloseMode()
 *
 * $ONELINER$
 * Set what the close button of the window does
 *
 * $SYNTAX$
 * GtSetCloseMode( nMode ) --> NIL
 *
 * $ARGUMENTS$
 * `nMode`: the new close mode:
 *
 * - 0: closing the window ends the program as QUIT does.
 * - 1: closing the window puts the event K_CLOSE into the keyboard buffer
 *   and the program goes on.
 * - 2: closing the window is disabled.
 *
 * Decimals are cut off, so 1.9 means 1. Any other value is ignored and
 * the mode stays.
 *
 * $RETURNS$
 * NIL. The previous mode is not returned, read it with GtGetCloseMode()
 * before the call.
 *
 * $DESCRIPTION$
 * GtSetCloseMode() decides what happens when the user clicks the close
 * button of the window. With mode 1 the program reads K_CLOSE and decides
 * itself, for example asks whether to save its data first.
 *
 * - GTWVT handles the close button and the Close item of the window menu.
 *   With mode 2 it shows both as disabled.
 * - GTXWC with mode 2 also asks the window manager to remove the close
 *   function of the window.
 * - GTSDL3 and GTGLFW ignore the click with mode 2. The button stays as it
 *   was.
 * - GTANSI has no window and ignores the mode.
 *
 * $NOTES$
 * GTWVT, GTSDL3 and GTGLFW start with mode 0, GTXWC with mode 1.
 *
 * K_CLOSE is defined in inkey.ch. Inkey() returns it only when its event
 * mask contains INKEY_GTEVENT, for example `Inkey( 0, INKEY_ALLEVENTS )`.
 * Without it Inkey() drops the event.
 *
 * GtSetCloseMode() needs a screen driver. Without one it raises an error.
 * `nMode` that is missing or not a number raises argument error 1102.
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
 * GtGetCloseMode(), GtIsGraphic(), GtSetTitle()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nOld := GtGetCloseMode()

   s_Check( 'GtSetCloseMode() is NIL         ', GtSetCloseMode( 2 ), NIL )
   s_Check( 'Mode 2                          ', GtGetCloseMode(), IIF( GtIsGraphic(), 2, 0 ) )

   GtSetCloseMode( 1 )
   s_Check( 'Mode 1                          ', GtGetCloseMode(), IIF( GtIsGraphic(), 1, 0 ) )

   // decimals are cut off
   GtSetCloseMode( 2.9 )
   s_Check( 'Mode 2.9 gives 2                ', GtGetCloseMode(), IIF( GtIsGraphic(), 2, 0 ) )

   // a mode out of range changes nothing
   GtSetCloseMode( 5 )
   s_Check( 'Mode 5 ignored                  ', GtGetCloseMode(), IIF( GtIsGraphic(), 2, 0 ) )
   GtSetCloseMode( -1 )
   s_Check( 'Mode -1 ignored                 ', GtGetCloseMode(), IIF( GtIsGraphic(), 2, 0 ) )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetCloseMode() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetCloseMode( NIL ) } ), 1102 )
   s_Check( 'String: error 1102              ', s_ErrorCode( {|| GtSetCloseMode( "1" ) } ), 1102 )

   GtSetCloseMode( nOld )
   s_Check( 'Mode restored                   ', GtGetCloseMode(), nOld )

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
