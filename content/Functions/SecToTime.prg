/*
 * $DOC$
 * $NAME$
 * SecToTime()
 *
 * $ONELINER$
 * Convert numeric seconds into a time formatted character string
 *
 * $SYNTAX$
 * SecToTime( [nSeconds], [lHundredth] ) --> cTime
 *
 * $ARGUMENTS$
 * `nSeconds`: a number of seconds. Without it the current time of day.
 *
 * `lHundredth`: `.T.` adds the hundredths of a second. The default is `.F.`.
 *
 * $RETURNS$
 * The time as `"hh:mm:ss"`, or `"hh:mm:ss:cc"` with the hundredths.
 *
 * $DESCRIPTION$
 * SecToTime() writes seconds as a time. Full days are left out, so 90000
 * seconds are `"01:00:00"`. Days() counts the days.
 *
 * TimeToSec() is the reverse.
 *
 * $NOTES$
 * A negative number gives `"00:00:00"`.
 *
 * `nSeconds` that is not a number, or `lHundredth` that is not a logical
 * value, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * SecToTime( nEnd - nBegin )   OK
 * SecToTime( 45873.22, .T. )   OK
 * SecToTime( 45366.98 )        OK
 * SecToTime( 90000 )           OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Days(), TString(), Time(), TimeToSec()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nBegin := 170
   LOCAL nEnd   := 3656

   Check( 'SecToTime( nEnd - nBegin )   ', SecToTime( nEnd - nBegin ), "00:58:06" )
   Check( 'SecToTime( 45873.22, .T. )   ', SecToTime( 45873.22, .T. ), "12:44:33:22" )
   Check( 'SecToTime( 45366.98 )        ', SecToTime( 45366.98 ), "12:36:06" )
   Check( 'SecToTime( 90000 )           ', SecToTime( 90000 ), "01:00:00" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
