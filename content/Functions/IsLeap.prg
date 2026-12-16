/*
 * $DOC$
 * $NAME$
 * IsLeap()
 *
 * $ONELINER$
 * Check if a Date value belongs to a leap year
 *
 * $SYNTAX$
 * IsLeap( [dDate] ) --> lIsLeapYear
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * `.T.` when the year of the date is a leap year, `.F.` when it is not or
 * when the date is empty.
 *
 * $DESCRIPTION$
 * A leap year has 366 days and 29 days in February. It is every fourth year,
 * but not a full century, unless 400 divides it: 2000 was a leap year and
 * 1900 was not.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * IsLeap( SToD( "20240101" ) ) OK
 * IsLeap( SToD( "20260101" ) ) OK
 * IsLeap( SToD( "19000101" ) ) OK
 * IsLeap( SToD( "20000101" ) ) OK
 * IsLeap()                     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DaysInMonth(), DoY(), LastDayOM(), Year()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'IsLeap( SToD( "20240101" ) ) ', IsLeap( SToD( "20240101" ) ), .T. )
   Check( 'IsLeap( SToD( "20260101" ) ) ', IsLeap( SToD( "20260101" ) ), .F. )
   Check( 'IsLeap( SToD( "19000101" ) ) ', IsLeap( SToD( "19000101" ) ), .F. )
   Check( 'IsLeap( SToD( "20000101" ) ) ', IsLeap( SToD( "20000101" ) ), .T. )
   Check( 'IsLeap()                     ', IsLeap(), IsLeap( Date() ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
