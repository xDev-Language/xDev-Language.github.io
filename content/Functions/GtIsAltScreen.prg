/*
 * $DOC$
 * $NAME$
 * GtIsAltScreen()
 *
 * $ONELINER$
 * Check whether the program draws on the alternate screen of the terminal
 *
 * $SYNTAX$
 * GtIsAltScreen() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the program draws on the alternate screen of the terminal,
 * `.F.` when it draws on the normal screen or the driver has no terminal.
 *
 * $DESCRIPTION$
 * A terminal has two screens. The normal screen holds the lines of the
 * shell and keeps them in its history. The alternate screen is a second
 * screen of the same size without history. While a program draws on it,
 * the normal screen stays as it was, and when the terminal switches back
 * the lines of the shell are shown again as before the program.
 *
 * GtIsAltScreen() gives the state set with GtSetAltScreen(). The driver
 * keeps the state itself, so the result follows GtSetAltScreen() at once.
 *
 * - GTANSI starts with `.F.`: the program draws on the normal screen and
 *   what it has written stays there after it ends. It returns `.T.` only
 *   after GtSetAltScreen( .T. ) and only when its output is a terminal (on
 *   Windows a console that accepts escape sequences). With the output
 *   redirected to a file or a pipe it stays `.F.`.
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW draw in a window of their own, have no
 *   terminal and always return `.F.`.
 *
 * $NOTES$
 * GtIsAltScreen() only reads the state. An argument given to it is
 * ignored.
 *
 * GtIsAltScreen() needs a screen driver. Without one it raises error 1901.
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
 * GtSetAltScreen(), GtIsStdOutConsole(), GtIsGraphic()
 *
 * $DOCEND$
 */

REQUEST GTANSI

PROCEDURE Main()

   LOCAL lOld := GtIsAltScreen()
   // GTANSI starts with OutStd() on the screen only when its output is a terminal
   LOCAL lTerminal := .NOT. GtIsGraphic() .AND. GtIsStdOutConsole()

   s_Check( 'GtIsAltScreen() is logical      ', ValType( lOld ), "L" )
   s_Check( 'At start the normal screen      ', lOld, .F. )

   GtSetAltScreen( .T. )
   s_Check( 'After GtSetAltScreen( .T. )     ', GtIsAltScreen(), lTerminal )

   GtSetAltScreen( .F. )
   s_Check( 'After GtSetAltScreen( .F. )     ', GtIsAltScreen(), .F. )

   GtSetAltScreen( lOld )
   s_Check( 'State restored                  ', GtIsAltScreen(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
