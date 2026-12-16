/*
 * $DOC$
 * $NAME$
 * GtSetMaximized()
 *
 * $ONELINER$
 * Maximize the window or give it back its normal size
 *
 * $SYNTAX$
 * GtSetMaximized( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` maximizes the window, `.F.` gives a maximized window back
 * its normal size.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetMaximized( .T. ) makes the window of the program as large as the
 * screen allows, with its frame and title still shown. GtSetMaximized( .F. )
 * gives a maximized window its former size. A window that is not maximized
 * stays as it is.
 *
 * The driver handles the new size of the window as when the user resizes
 * it.
 *
 * - GTWVT, GTSDL3, GTGLFW and GTXWC maximize the window.
 * - GTWVT and GTGLFW ignore the call while the window is in full screen.
 * - GTWVT keeps the state when its window is not open yet and opens the
 *   window maximized.
 * - GTSDL3 waits until the window has changed.
 * - GTXWC asks the window manager, which makes the change in its own time.
 * - GTANSI has no window and does nothing.
 *
 * $NOTES$
 * GtIsMaximized() gives the state. With GTXWC it can give the old state
 * until the window manager has made the change.
 *
 * GtSetMaximized() needs a screen driver. Without one it raises an error.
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
 * GtIsMaximized(), GtSetMinimized(), GtSetFullScreen(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'Returns NIL', GtSetMaximized( .F. ), NIL )

   IF GtIsGraphic()
      GtSetMaximized( .T. )
      Inkey( 0.5 )
      s_Check( 'Maximized', GtIsMaximized(), .T. )

      // back to the normal size
      GtSetMaximized( .F. )
      Inkey( 0.5 )
      s_Check( 'Normal size again', GtIsMaximized(), .F. )
   ELSE
      GtSetMaximized( .T. )
      s_Check( 'Text terminal keeps its size', GtIsMaximized(), .F. )
   ENDIF

   s_Check( 'Expected argument error: no argument', s_ErrorCode( {|| GtSetMaximized() } ), 1102 )
   s_Check( 'Expected argument error: not logical', s_ErrorCode( {|| GtSetMaximized( 1 ) } ), 1102 )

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
