/*
 * $DOC$
 * $NAME$
 * TimeToSec()
 *
 * $ONELINER$
 * Calculate the number of seconds since midnight
 *
 * $SYNTAX$
 * TimeToSec( [cTime] ) --> nSeconds
 *
 * $ARGUMENTS$
 * `cTime`: a time as `"hh"`, `"hh:mm"`, `"hh:mm:ss"` or `"hh:mm:ss:cc"`,
 * where `cc` are hundredths of a second. Without it the current time.
 *
 * $RETURNS$
 * The seconds since midnight, with hundredths when the time has them. 0 when
 * the time is not valid.
 *
 * $DESCRIPTION$
 * TimeToSec() makes a number from a time, so times can be compared and
 * subtracted. SecToTime() is the reverse.
 *
 * $NOTES$
 * Midnight is also 0. TimeValid() tells whether a time is valid.
 *
 * `cTime` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TimeToSec( "12:44:33:22" )            OK
 * TimeToSec( "12:00" )                  OK
 * TimeToSec( cEnd ) - TimeToSec( cBegin ) OK
 * TimeToSec( "25:00:00" )               OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * SecToTime(), Seconds(), Secs(), TimeValid()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cBegin := "12:55:44:33"
   LOCAL cEnd   := "14:56:12:22"

   Check( 'TimeToSec( "12:44:33:22" )            ', TimeToSec( "12:44:33:22" ), 45873.22 )
   Check( 'TimeToSec( "12:00" )                  ', TimeToSec( "12:00" ), 43200 )
   Check( 'TimeToSec( cEnd ) - TimeToSec( cBegin ) ', Round( TimeToSec( cEnd ) - TimeToSec( cBegin ), 2 ), 7227.89 )
   Check( 'TimeToSec( "25:00:00" )               ', TimeToSec( "25:00:00" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
