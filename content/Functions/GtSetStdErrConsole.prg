/*
 * $DOC$
 * $NAME$
 * GtSetStdErrConsole()
 *
 * $ONELINER$
 * Set whether OutErr() writes on the screen of the driver
 *
 * $SYNTAX$
 * GtSetStdErrConsole( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` writes the text of OutErr() on the screen of the driver,
 * `.F.` writes it to the standard error stream of the process.
 *
 * $RETURNS$
 * NIL. The previous setting is not returned, read it with
 * GtIsStdErrConsole() before the call.
 *
 * $DESCRIPTION$
 * After GtSetStdErrConsole( .T. ) the text of OutErr() is written on the
 * screen at the cursor, as the text of QQOut(), and moves the cursor. It
 * no longer reaches the standard error stream, also when the stream is
 * redirected to a file or a pipe.
 *
 * After GtSetStdErrConsole( .F. ) the text of OutErr() is written to the
 * standard error stream of the process and the stream is flushed after
 * each call. The screen of the driver and its cursor do not change.
 *
 * GtIsStdErrConsole() returns the new state at once. Every driver keeps
 * the setting in its common part, so the function works the same in all
 * of them. Only the state they start with differs:
 *
 * - GTANSI starts with `.T.` when both its output and the standard error
 *   stream are a terminal, otherwise with `.F.`. On a terminal the stream
 *   and the screen of the driver are the same place, so text written to
 *   the stream would be drawn over by the next change of the screen. When
 *   only the standard error stream is redirected, `.T.` keeps the text of
 *   OutErr() out of the file and shows it on the screen.
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW start with `.F.`. `.T.` shows the text
 *   of OutErr() in the window instead.
 *
 * $NOTES$
 * The setting changes only OutErr(). OutStd() has its own setting, see
 * GtSetStdOutConsole(). The text of OutErr() never goes to the files of
 * SET ALTERNATE and SET EXTRA or to the printer.
 *
 * GtSetStdErrConsole() needs a screen driver. Without one it raises error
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
 * GtIsStdErrConsole(), GtSetStdOutConsole(), QQOut(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsStdErrConsole()

   s_Check( 'GtSetStdErrConsole() is NIL     ', GtSetStdErrConsole( .T. ), NIL )
   s_Check( 'OutErr() on the screen          ', GtIsStdErrConsole(), .T. )

   // The text goes through the screen, as QQOut() does
   OutErr( Chr( 13 ) + Chr( 10 ) + 'Line written by OutErr()' )

   GtSetStdErrConsole( .F. )
   s_Check( 'OutErr() to the stream          ', GtIsStdErrConsole(), .F. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetStdErrConsole() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetStdErrConsole( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetStdErrConsole( 1 ) } ), 1102 )
   s_Check( 'An error keeps the state        ', GtIsStdErrConsole(), .F. )

   GtSetStdErrConsole( lOld )
   s_Check( 'State restored                  ', GtIsStdErrConsole(), lOld )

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
