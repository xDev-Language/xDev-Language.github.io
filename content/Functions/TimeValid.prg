/*
 * $DOC$
 * $NAME$
 * TimeValid()
 *
 * $ONELINER$
 * Check if a character string is a valid time string
 *
 * $SYNTAX$
 * TimeValid( cTime ) --> lIsTimeString
 *
 * $ARGUMENTS$
 * `cTime`: the string to check.
 *
 * $RETURNS$
 * `.T.` when the string is a time, otherwise `.F.`.
 *
 * $DESCRIPTION$
 * A time is `"hh"`, `"hh:mm"`, `"hh:mm:ss"` or `"hh:mm:ss:cc"`, where `cc`
 * are hundredths of a second. The hours go from 00 to 23, the minutes and
 * seconds from 00 to 59. Each part has two digits.
 *
 * Use TimeValid() to check what the user typed in.
 *
 * $NOTES$
 * Spaces are not allowed, so use AllTrim() on the text of a form field.
 *
 * `cTime` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TimeValid( "12:59:59:99" )  OK
 * TimeValid( "12" )           OK
 * TimeValid( Trim( cBegin ) ) OK
 * TimeValid( cBegin )         OK
 * TimeValid( "24" )           OK
 * TimeValid( "12:60" )        OK
 * TimeValid( "12:1" )         OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AllTrim(), Time(), TimeToSec()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cBegin := "12:30      "

   Check( 'TimeValid( "12:59:59:99" )  ', TimeValid( "12:59:59:99" ), .T. )
   Check( 'TimeValid( "12" )           ', TimeValid( "12" ), .T. )
   Check( 'TimeValid( Trim( cBegin ) ) ', TimeValid( Trim( cBegin ) ), .T. )
   Check( 'TimeValid( cBegin )         ', TimeValid( cBegin ), .F. )
   Check( 'TimeValid( "24" )           ', TimeValid( "24" ), .F. )
   Check( 'TimeValid( "12:60" )        ', TimeValid( "12:60" ), .F. )
   Check( 'TimeValid( "12:1" )         ', TimeValid( "12:1" ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
