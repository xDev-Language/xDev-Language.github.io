/*
 * $DOC$
 * $NAME$
 * ElapTime()
 *
 * $ONELINER$
 * Calculate the time elapsed between a start and an end time
 *
 * $SYNTAX$
 * ElapTime( cStartTime, cEndTime ) --> cElapsedTime
 *
 * $ARGUMENTS$
 * `cStartTime`: the start as `"hh:mm:ss"`.
 *
 * `cEndTime`: the end as `"hh:mm:ss"`.
 *
 * $RETURNS$
 * The time between them as `"hh:mm:ss"`. An empty string when one of them is
 * not a valid time.
 *
 * $DESCRIPTION$
 * ElapTime() subtracts two times of day. When the end is earlier than the
 * start, it is taken as a time on the next day, so a night shift is counted
 * correctly.
 *
 * $NOTES$
 * A time of more than one day cannot be measured this way. Use the dates too.
 *
 * Time() gives the current time in the right form.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ElapTime( "08:00:00", "16:45:30" ) OK
 * ElapTime( "23:00:00", "01:30:00" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Secs(), Time(), TimeValid()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'ElapTime( "08:00:00", "16:45:30" ) ', ElapTime( "08:00:00", "16:45:30" ), "08:45:30" )
   Check( 'ElapTime( "23:00:00", "01:30:00" ) ', ElapTime( "23:00:00", "01:30:00" ), "02:30:00" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
