/*
 * $DOC$
 * $NAME$
 * GtSetMinimized()
 *
 * $ONELINER$
 * Minimize the window or bring it back
 *
 * $SYNTAX$
 * GtSetMinimized( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` minimizes the window, `.F.` brings a minimized window back
 * to its former size and place.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetMinimized( .T. ) hides the window of the program as the minimize
 * button of its frame does. GtSetMinimized( .F. ) shows it again. The
 * program goes on running while its window is minimized.
 *
 * - GTWVT, GTSDL3, GTGLFW and GTXWC minimize the window.
 * - GTWVT opens its window first when it is not open yet.
 * - GTWVT, GTSDL3 and GTGLFW bring back only a minimized window. With
 *   `.F.` any other window stays as it is.
 * - GTXWC with `.F.` shows the window and raises it above the other
 *   windows, also when it was not minimized.
 * - GTSDL3 waits until the window has changed.
 * - GTXWC asks the window manager, which makes the change in its own time.
 * - GTANSI has no window and does nothing.
 *
 * $NOTES$
 * GtIsMinimized() gives the state. With GTXWC it can give the old state
 * until the window manager has made the change.
 *
 * GtSetMinimized() needs a screen driver. Without one it raises an error.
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
 * GtIsMinimized(), GtSetMaximized(), GtSetFullScreen(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'Returns NIL', GtSetMinimized( .F. ), NIL )

   IF GtIsGraphic()
      GtSetMinimized( .T. )
      Inkey( 0.5 )
      s_Check( 'Minimized', GtIsMinimized(), .T. )

      // the window comes back
      GtSetMinimized( .F. )
      Inkey( 0.5 )
      s_Check( 'Shown again', GtIsMinimized(), .F. )
   ELSE
      GtSetMinimized( .T. )
      s_Check( 'Text terminal stays', GtIsMinimized(), .F. )
   ENDIF

   s_Check( 'Expected argument error: no argument', s_ErrorCode( {|| GtSetMinimized() } ), 1102 )
   s_Check( 'Expected argument error: not logical', s_ErrorCode( {|| GtSetMinimized( "Y" ) } ), 1102 )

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
