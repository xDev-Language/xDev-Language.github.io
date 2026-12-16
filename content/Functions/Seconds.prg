/*
 * $DOC$
 * $NAME$
 * Seconds()
 *
 * $ONELINER$
 * Return the number of seconds elapsed since midnight
 *
 * $SYNTAX$
 * Seconds( ) --> nSeconds
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of seconds since midnight of the local time, with hundredths of
 * a second. The value is from 0 to 86399.99.
 *
 * $DESCRIPTION$
 * Seconds() reads the system clock and counts the hours, the minutes and the
 * seconds of the local time as seconds. It adds the hundredths of the
 * current second. Smaller parts of the second are cut off, not rounded.
 *
 * Save Seconds() before a task and subtract it from Seconds() after the task
 * to measure how long the task took.
 *
 * $NOTES$
 * The count starts again from 0 at midnight. A task that runs past midnight
 * gives a negative difference. Add 86400 to such a difference.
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
 * Time(), Secs(), ElapTime(), Date()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nSeconds := Seconds()

   s_Check( 'ValType( Seconds() )              ', ValType( nSeconds ), "N" )
   s_Check( 'Seconds() >= 0                    ', nSeconds >= 0, .T. )
   s_Check( 'Seconds() < 86400                 ', nSeconds < 86400, .T. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
