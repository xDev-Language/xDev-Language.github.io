/*
 * $DOC$
 * $NAME$
 * GtSetFullScreen()
 *
 * $ONELINER$
 * Switch the full screen of the window on or off
 *
 * $SYNTAX$
 * GtSetFullScreen( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` switches the full screen on, `.F.` switches it off.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetFullScreen( .T. ) makes the window of the program cover the whole
 * screen without its frame and title. GtSetFullScreen( .F. ) gives the
 * window its frame back. A call with the state the window already has
 * changes nothing.
 *
 * The driver handles the new size of the window as when the user resizes
 * it.
 *
 * - GTWVT removes the frame and makes the window as large as the screen.
 *   Leaving the full screen gives the window its normal size, also when it
 *   was maximized before. When the window is not open yet, GTWVT keeps the
 *   state and opens the window in full screen.
 * - GTGLFW puts the window on the screen it is on, at the current
 *   resolution of that screen. Leaving the full screen puts the window
 *   back at its former place and size. Without a screen to use nothing
 *   changes.
 * - GTSDL3 switches the full screen and waits until the window has
 *   changed.
 * - GTXWC asks the window manager, which makes the change in its own time.
 * - GTANSI has no window and does nothing.
 *
 * After GtSetAltEnter( .T. ) the user also switches the full screen on and
 * off with Alt+Enter in GTWVT, GTXWC, GTSDL3 and GTGLFW.
 *
 * $NOTES$
 * The full screen is off when the program starts.
 *
 * GtIsFullScreen() gives the state. With GTXWC it can give the old state
 * until the window manager has made the change.
 *
 * GtSetFullScreen() needs a screen driver. Without one it raises an error.
 * `lOn` that is missing or not a logical value raises argument error 1102.
 *
 * The example deliberately calls the function with invalid arguments.
 * These calls must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues. A missing or different error fails
 * the check labelled 'Expected argument error'.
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
 * GtIsFullScreen(), GtSetMaximized(), GtSetMinimized(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'Returns NIL', GtSetFullScreen( .F. ), NIL )

   IF GtIsGraphic()
      GtSetFullScreen( .T. )
      Inkey( 0.5 )
      s_Check( 'Full screen', GtIsFullScreen(), .T. )

      // the window gets its frame back
      GtSetFullScreen( .F. )
      Inkey( 0.5 )
      s_Check( 'Window again', GtIsFullScreen(), .F. )
   ELSE
      GtSetFullScreen( .T. )
      s_Check( 'Text terminal stays', GtIsFullScreen(), .F. )
   ENDIF

   s_Check( 'Expected argument error: no argument', s_ErrorCode( {|| GtSetFullScreen() } ), 1102 )
   s_Check( 'Expected argument error: not logical', s_ErrorCode( {|| GtSetFullScreen( 1 ) } ), 1102 )

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( xResult == xExpected, "OK", "ERROR" ) )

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
