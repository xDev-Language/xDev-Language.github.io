/*
 * $DOC$
 * $NAME$
 * GtIsStdOutConsole()
 *
 * $ONELINER$
 * Check whether OutStd() writes on the screen of the driver
 *
 * $SYNTAX$
 * GtIsStdOutConsole() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the text of OutStd() is written on the screen of the driver,
 * `.F.` when it goes to the standard output stream of the process.
 *
 * $DESCRIPTION$
 * GtIsStdOutConsole() gives the state set with GtSetStdOutConsole(). With
 * `.T.` the text of OutStd() is written on the screen at the cursor, as the
 * text of QQOut(): carriage return, line feed, backspace, bell and tab
 * work and the screen scrolls at the bottom. With `.F.` the text is
 * written to the standard output stream of the process, that is the
 * terminal, a file or a pipe given by redirection, and the stream is
 * flushed after each call.
 *
 * The state a program starts with depends on the driver:
 *
 * - GTANSI starts with `.T.` when its output is a terminal (on Windows a
 *   console that accepts escape sequences). The text then goes through the
 *   screen and is not written past it, where it would be drawn over. When
 *   the output is redirected to a file or a pipe it starts with `.F.`.
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW start with `.F.`. The text of OutStd()
 *   goes to the stream the process was given, not into the window.
 *
 * The state is kept by the common part of every driver, so the result
 * follows GtSetStdOutConsole() at once in all of them.
 *
 * $NOTES$
 * The setting changes only OutStd(). QOut(), QQOut() and the ? command do
 * not depend on it.
 *
 * GtIsStdOutConsole() only reads the state. An argument given to it is
 * ignored.
 *
 * GtIsStdOutConsole() needs a screen driver. Without one it raises error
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
 * GtSetStdOutConsole(), GtIsStdErrConsole(), QOut(), QQOut(), GtIsGraphic()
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

   s_Check( 'GtIsStdOutConsole() is logical  ', ValType( lOld ), "L" )
   s_Check( 'At start .F. in a window        ', lOld .AND. GtIsGraphic(), .F. )

   GtSetStdOutConsole( .T. )
   s_Check( 'After GtSetStdOutConsole( .T. ) ', GtIsStdOutConsole(), .T. )

   // Written on the screen in every driver
   OutStd( Chr( 13 ) + Chr( 10 ) + 'OutStd() on the screen' )

   GtSetStdOutConsole( .F. )
   s_Check( 'After GtSetStdOutConsole( .F. ) ', GtIsStdOutConsole(), .F. )

   GtSetStdOutConsole( lOld )
   s_Check( 'State restored                  ', GtIsStdOutConsole(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
