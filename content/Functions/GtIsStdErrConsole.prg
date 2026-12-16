/*
 * $DOC$
 * $NAME$
 * GtIsStdErrConsole()
 *
 * $ONELINER$
 * Check whether OutErr() writes on the screen of the driver
 *
 * $SYNTAX$
 * GtIsStdErrConsole() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the text of OutErr() is written on the screen of the driver,
 * `.F.` when it goes to the standard error stream of the process.
 *
 * $DESCRIPTION$
 * GtIsStdErrConsole() gives the state set with GtSetStdErrConsole(). With
 * `.T.` the text of OutErr() is written on the screen at the cursor, as the
 * text of QQOut(): carriage return, line feed, backspace, bell and tab
 * work and the screen scrolls at the bottom. With `.F.` the text is
 * written to the standard error stream of the process, that is the
 * terminal, a file or a pipe given by redirection, and the stream is
 * flushed after each call.
 *
 * The state a program starts with depends on the driver:
 *
 * - GTANSI starts with `.T.` when both its output and the standard error
 *   stream are a terminal (on Windows a console). The text then goes
 *   through the screen and is not written past it, where it would be drawn
 *   over. When either of them is redirected to a file or a pipe it starts
 *   with `.F.`, so the text of OutErr() reaches the file.
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW start with `.F.`. The text of OutErr()
 *   goes to the stream the process was given, not into the window.
 *
 * The state is kept by the common part of every driver, so the result
 * follows GtSetStdErrConsole() at once in all of them.
 *
 * $NOTES$
 * The setting changes only OutErr(). OutStd() has its own setting, see
 * GtIsStdOutConsole().
 *
 * GtIsStdErrConsole() only reads the state. An argument given to it is
 * ignored.
 *
 * GtIsStdErrConsole() needs a screen driver. Without one it raises error
 * 1901.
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
 * GtSetStdErrConsole(), GtIsStdOutConsole(), QQOut(), GtIsGraphic()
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

   s_Check( 'GtIsStdErrConsole() is logical  ', ValType( lOld ), "L" )
   s_Check( 'At start .F. in a window        ', lOld .AND. GtIsGraphic(), .F. )

   GtSetStdErrConsole( .T. )
   s_Check( 'After GtSetStdErrConsole( .T. ) ', GtIsStdErrConsole(), .T. )

   // Written on the screen in every driver
   OutErr( Chr( 13 ) + Chr( 10 ) + 'OutErr() on the screen' )

   GtSetStdErrConsole( .F. )
   s_Check( 'After GtSetStdErrConsole( .F. ) ', GtIsStdErrConsole(), .F. )

   GtSetStdErrConsole( lOld )
   s_Check( 'State restored                  ', GtIsStdErrConsole(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
