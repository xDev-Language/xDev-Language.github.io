/*
 * $DOC$
 * $NAME$
 * RunCapture()
 *
 * $ONELINER$
 * Execute an operating system command and return its output
 *
 * $SYNTAX$
 * RunCapture( cCommand, [@nExitCode] ) --> cOutput
 *
 * $ARGUMENTS$
 * `cCommand`: the command line to execute, as it is typed in the command
 * interpreter of the system.
 *
 * `@nExitCode`: a variable passed by reference that gets the exit code of
 * the command. It is optional. A value passed without `@` is accepted and
 * not changed.
 *
 * $RETURNS$
 * The text the command wrote to its standard output and standard error
 * streams, or an empty string when the command wrote nothing or could not
 * be started.
 *
 * $DESCRIPTION$
 * RunCapture() adds ` 2>&1` to the end of `cCommand` and gives the result
 * to the command interpreter of the system: cmd.exe on Windows, /bin/sh on
 * Linux. The command runs with the current directory and the environment
 * of the program. RunCapture() reads everything the command writes and
 * waits until the command ends.
 *
 * Because of the added ` 2>&1`, the standard error stream of the command
 * goes to the same place as its standard output. Both are captured in the
 * order the command writes them. When `cCommand` sends its standard output
 * to a file with `>`, the error text goes to that file too and the result
 * is empty.
 *
 * The output is returned byte by byte as the command wrote it. xDev does
 * not convert the code page or the line ends: on Windows the lines of
 * cmd.exe end with CR LF, on Linux with LF. The last line end is kept.
 * There is no size limit other than the memory.
 *
 * `nExitCode` gets:
 *
 * - the exit code of the command, 0 when it succeeded,
 * - on Linux, 128 plus the signal number when a signal ended the command,
 * - -1 when the command interpreter could not be started.
 *
 * RunCapture() does not suspend the screen driver. The command keeps the
 * standard input of the program, so a command that waits for input waits
 * for the keyboard.
 *
 * $NOTES$
 * `cCommand` that is missing or not a string raises error 1102.
 * A second argument that is given and is neither NIL nor a number raises
 * error 1102. In both cases no command is executed.
 *
 * On Windows the echo command of cmd.exe also writes the space that stands
 * before the added ` 2>&1`, so `echo xdev` can return `xdev` with a space
 * before the line end. Trim the result when the exact text matters.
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
 * Run(), ErrorLevel(), OS(), GetEnv()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   // cmd.exe on Windows and /bin/sh on Linux both know echo.
   // The command only writes a fixed text and changes nothing.
   LOCAL cCommand := "echo xdev"
   LOCAL cEol := IIF( OS() == "Windows", Chr( 13 ) + Chr( 10 ), Chr( 10 ) )
   LOCAL nExit := 99
   LOCAL nCopy := 99
   LOCAL cOutput

   cOutput := RunCapture( cCommand, @nExit )

   s_Check( 'ValType( cOutput )                ', ValType( cOutput ), "C" )
   s_Check( 'The text of the command           ', s_Line( cOutput ), "xdev" )
   s_Check( 'The line end of the system        ', Right( cOutput, Len( cEol ) ), cEol )
   s_Check( 'nExit after a good command        ', nExit, 0 )

   // Without @ the variable is not changed
   RunCapture( cCommand, nCopy )
   s_Check( 'nCopy passed without @            ', nCopy, 99 )

   // The second argument is optional
   s_Check( 'RunCapture( cCommand )            ', s_Line( RunCapture( cCommand ) ), "xdev" )

   s_Check( 'RunCapture( 1 ): error 1102       ', s_ErrorCode( {|| RunCapture( 1 ) } ), 1102 )
   s_Check( 'RunCapture(): error 1102          ', s_ErrorCode( {|| RunCapture() } ), 1102 )
   s_Check( 'Second argument "x": error 1102   ', s_ErrorCode( {|| RunCapture( cCommand, "x" ) } ), 1102 )

RETURN

// The text without CR, LF and spaces at the end
STATIC FUNCTION s_Line( cText )

RETURN RTrim( StrTran( StrTran( cText, Chr( 13 ), "" ), Chr( 10 ), "" ) )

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
