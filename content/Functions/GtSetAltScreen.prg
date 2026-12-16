/*
 * $DOC$
 * $NAME$
 * GtSetAltScreen()
 *
 * $ONELINER$
 * Switch the alternate screen of the terminal on or off
 *
 * $SYNTAX$
 * GtSetAltScreen( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` makes the program draw on the alternate screen of the
 * terminal, `.F.` makes it draw on the normal screen again.
 *
 * $RETURNS$
 * NIL. The previous setting is not returned, read it with GtIsAltScreen()
 * before the call.
 *
 * $DESCRIPTION$
 * A terminal has two screens. The normal screen holds the lines of the
 * shell and keeps them in its history. The alternate screen is a second
 * screen of the same size without history. While a program draws on it,
 * the normal screen stays as it was.
 *
 * GTANSI starts on the normal screen, as an xBase program in a terminal
 * does: what the program has written stays there after it ends and the
 * shell goes on below it. After GtSetAltScreen( .T. ) the program draws on
 * the alternate screen, and when it ends the terminal shows the screen of
 * the shell again, with its cursor, as before the program.
 *
 * A change of the setting sends the escape sequence of the terminal at
 * once and draws the whole screen of the program again on the screen
 * switched to, so its contents are not lost. GtIsAltScreen() returns the
 * new state at once.
 *
 * GTANSI leaves the alternate screen and comes back to it:
 *
 * - at the end of the program, when the driver gives the terminal back,
 * - for RUN and Run(), so the other program writes on the screen of the
 *   shell, and goes back to the alternate screen after it,
 * - on Linux when a signal stops the program, and again when it continues,
 *   and when a signal ends it,
 * - on Windows when the console is closed or Ctrl+Break ends the program.
 *
 * The setting does nothing in these cases:
 *
 * - GTANSI does nothing when its output is not a terminal, for example
 *   when it is redirected to a file. GtIsAltScreen() stays `.F.`.
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW draw in a window of their own and
 *   ignore the setting.
 *
 * $NOTES$
 * GtSetAltScreen() needs a screen driver. Without one it raises error
 * 1901. `lOn` that is missing or not a logical value raises argument error
 * 1102, also without a screen driver.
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
 * GtIsAltScreen(), GtSetStdOutConsole(), GtIsGraphic()
 *
 * $DOCEND$
 */

REQUEST GTANSI

PROCEDURE Main()

   LOCAL lOld := GtIsAltScreen()
   // GTANSI starts with OutStd() on the screen only when its output is a terminal
   LOCAL lTerminal := .NOT. GtIsGraphic() .AND. GtIsStdOutConsole()

   s_Check( 'GtSetAltScreen( .T. ) is NIL    ', GtSetAltScreen( .T. ), NIL )
   s_Check( 'Alternate screen in a terminal  ', GtIsAltScreen(), lTerminal )

   GtSetAltScreen( .F. )
   s_Check( 'Normal screen                   ', GtIsAltScreen(), .F. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetAltScreen() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetAltScreen( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetAltScreen( 1 ) } ), 1102 )
   s_Check( 'An error keeps the state        ', GtIsAltScreen(), .F. )

   GtSetAltScreen( lOld )
   s_Check( 'State restored                  ', GtIsAltScreen(), lOld )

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
