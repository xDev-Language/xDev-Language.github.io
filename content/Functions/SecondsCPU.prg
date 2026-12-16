/*
 * $DOC$
 * $NAME$
 * SecondsCPU()
 *
 * $ONELINER$
 * Return the CPU time used by the current process
 *
 * $SYNTAX$
 * SecondsCPU( [nWhichTime] ) --> nSeconds
 *
 * $ARGUMENTS$
 * `nWhichTime`: which time to return, 3 by default:
 *
 * | Value | Time |
 * |---|---|
 * | 1 | the code of the program |
 * | 2 | the system working for the program |
 * | 3 | both |
 * | 11, 12, 13 | the same with the finished child processes |
 *
 * $RETURNS$
 * The time in seconds, with a fraction.
 *
 * $DESCRIPTION$
 * SecondsCPU() counts only the time when the processor worked for this
 * program. Waiting for a key or for a file is not counted. This makes it
 * better than Seconds() for comparing the speed of two ways to do a thing.
 *
 * $NOTES$
 * Only Linux reports the child processes. On Windows 11, 12 and 13 are the
 * same as 1, 2 and 3.
 *
 * `nWhichTime` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * SecondsCPU() >= 0    OK
 * SecondsCPU( 1 ) >= 0 OK
 * SecondsCPU( 2 ) >= 0 OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * MilliSeconds(), Seconds()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'SecondsCPU() >= 0    ', SecondsCPU() >= 0, .T. )
   Check( 'SecondsCPU( 1 ) >= 0 ', SecondsCPU( 1 ) >= 0, .T. )
   Check( 'SecondsCPU( 2 ) >= 0 ', SecondsCPU( 2 ) >= 0, .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
