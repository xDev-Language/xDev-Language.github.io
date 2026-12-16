/*
 * $DOC$
 * $NAME$
 * TString()
 *
 * $ONELINER$
 * Convert numeric seconds into a time formatted character string
 *
 * $SYNTAX$
 * TString( nSeconds ) --> cTimeString
 *
 * $ARGUMENTS$
 * `nSeconds`: a number of seconds.
 *
 * $RETURNS$
 * The time as `"hh:mm:ss"`, from `"00:00:00"` to `"23:59:59"`.
 *
 * $DESCRIPTION$
 * TString() writes seconds as a time of day. Full days are left out, so
 * 90061 seconds, which is one day, one hour, one minute and one second, are
 * `"01:01:01"`. Days() counts the days.
 *
 * Secs() is the reverse.
 *
 * $NOTES$
 * A negative number counts back from midnight: -1 is `"23:59:59"`.
 *
 * `nSeconds` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TString( 3661 )  OK
 * TString( 90061 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Days(), SecToTime(), Secs()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'TString( 3661 )  ', TString( 3661 ), "01:01:01" )
   Check( 'TString( 90061 ) ', TString( 90061 ), "01:01:01" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
