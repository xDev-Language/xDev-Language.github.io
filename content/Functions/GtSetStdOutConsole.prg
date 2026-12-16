/*
 * $DOC$
 * $NAME$
 * GtSetStdOutConsole()
 *
 * $ONELINER$
 * Set whether OutStd() writes on the screen of the driver
 *
 * $SYNTAX$
 * GtSetStdOutConsole( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` writes the text of OutStd() on the screen of the driver,
 * `.F.` writes it to the standard output stream of the process.
 *
 * $RETURNS$
 * NIL. The previous setting is not returned, read it with
 * GtIsStdOutConsole() before the call.
 *
 * $DESCRIPTION$
 * After GtSetStdOutConsole( .T. ) the text of OutStd() is written on the
 * screen at the cursor, as the text of QQOut(), and moves the cursor. It
 * no longer reaches the standard output stream, also when the stream is
 * redirected to a file or a pipe.
 *
 * After GtSetStdOutConsole( .F. ) the text of OutStd() is written to the
 * standard output stream of the process and the stream is flushed after
 * each call. The screen of the driver and its cursor do not change.
 *
 * GtIsStdOutConsole() returns the new state at once. Every driver keeps
 * the setting in its common part, so the function works the same in all
 * of them. Only the state they start with differs:
 *
 * - GTANSI starts with `.T.` when its output is a terminal and with `.F.`
 *   when the output is redirected. On a terminal the stream and the screen
 *   of the driver are the same place, so text written to the stream would
 *   be drawn over by the next change of the screen. When the output is
 *   redirected GTANSI writes the text of the screen to the file as it is,
 *   so with `.T.` the text of OutStd() still arrives there.
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW start with `.F.`. `.T.` shows the text
 *   of OutStd() in the window instead.
 *
 * $NOTES$
 * The setting changes only OutStd(). QOut(), QQOut() and the ? command do
 * not depend on it. The text of OutStd() never goes to the files of SET
 * ALTERNATE and SET EXTRA or to the printer.
 *
 * GtSetStdOutConsole() needs a screen driver. Without one it raises error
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
 * GtIsStdOutConsole(), GtSetStdErrConsole(), QOut(), QQOut(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsStdOutConsole()

   s_Check( 'GtSetStdOutConsole() is NIL     ', GtSetStdOutConsole( .T. ), NIL )
   s_Check( 'OutStd() on the screen          ', GtIsStdOutConsole(), .T. )

   // The text goes through the screen, as QQOut() does
   OutStd( Chr( 13 ) + Chr( 10 ) + 'Line written by OutStd()' )

   GtSetStdOutConsole( .F. )
   s_Check( 'OutStd() to the stream          ', GtIsStdOutConsole(), .F. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetStdOutConsole() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetStdOutConsole( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetStdOutConsole( 1 ) } ), 1102 )
   s_Check( 'An error keeps the state        ', GtIsStdOutConsole(), .F. )

   GtSetStdOutConsole( lOld )
   s_Check( 'State restored                  ', GtIsStdOutConsole(), lOld )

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
