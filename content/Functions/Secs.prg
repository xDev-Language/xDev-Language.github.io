/*
 * $DOC$
 * $NAME$
 * Secs()
 *
 * $ONELINER$
 * Calculate the number of seconds from a time string
 *
 * $SYNTAX$
 * Secs( cTime | dDateTime ) --> nSeconds
 *
 * $ARGUMENTS$
 * `cTime`: a time as `"hh"`, `"hh:mm"`, `"hh:mm:ss"` or `"hh:mm:ss:cc"`.
 *
 * `dDateTime`: a date. A date has no time, so the result is 0.
 *
 * $RETURNS$
 * The whole seconds since midnight. 0 when the time is not valid.
 *
 * $DESCRIPTION$
 * Secs() makes a number from a time, so times can be compared and
 * subtracted. TString() is the reverse.
 *
 * $NOTES$
 * The hundredths of a second are cut off. TimeToSec() keeps them.
 *
 * Midnight is also 0. TimeValid() tells whether a time is valid.
 *
 * An argument that is not a string or a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Secs( "01:01:01" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ElapTime(), TString(), TimeToSec(), TimeValid()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Secs( "01:01:01" ) ', Secs( "01:01:01" ), 3661 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
