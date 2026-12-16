/*
 * $DOC$
 * $NAME$
 * Run()
 *
 * $ONELINER$
 * Execute an operating system command
 *
 * $SYNTAX$
 * Run( cCommand ) --> NIL
 *
 * $ARGUMENTS$
 * `cCommand`: the command line to execute, as it is typed in the command
 * interpreter of the system.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * Run() gives `cCommand` to the command interpreter of the system and waits
 * until the command ends. On Windows the command runs in cmd.exe, on Linux
 * in /bin/sh. The text is passed unchanged, so the rules of that
 * interpreter apply: quotes, redirection with `>` and `<`, pipes with `|`
 * and the variables of the environment.
 *
 * The command uses the same console, the same standard input, output and
 * error streams and the same current directory as the program.
 *
 * Before the command starts, Run() flushes the standard output of the
 * program, so text written by OutStd() before the call appears before the
 * text of the command. When a screen driver is active, Run() asks the
 * driver to give the screen to the command, and the driver takes the
 * screen back when the command ends. Without a screen driver nothing is
 * suspended.
 *
 * The commands `RUN` and `!` call Run():
 *
 * - `RUN echo xdev` and `! echo xdev` pass the text after the command word
 *   as it is written.
 * - `RUN ( cCommand )` passes the value of the expression in parentheses.
 *
 * $NOTES$
 * Run() does not return the exit code of the command, the result is always
 * NIL. Use RunCapture() with `@nExitCode` when the exit code or the output
 * of the command is needed.
 *
 * `cCommand` that is missing or not a string raises error 1102 and no
 * command is executed.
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
 * RunCapture(), Quit(), ErrorLevel(), OS(), GetEnv()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   // cmd.exe on Windows and /bin/sh on Linux both know echo.
   // The command only writes a fixed text and changes nothing.
   LOCAL cCommand := "echo xdev"
   LOCAL xResult

   QOut( "The next line is written by the command:" )
   QOut( "" )
   xResult := Run( cCommand )

   s_Check( 'Run( cCommand ) gives NIL         ', xResult, NIL )
   s_Check( 'Run( 1 ): error 1102              ', s_ErrorCode( {|| Run( 1 ) } ), 1102 )
   s_Check( 'Run(): error 1102                 ', s_ErrorCode( {|| Run() } ), 1102 )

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
