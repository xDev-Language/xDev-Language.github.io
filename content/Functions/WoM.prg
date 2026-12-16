/*
 * $DOC$
 * $NAME$
 * WoM()
 *
 * $ONELINER$
 * Calculate the week number in a month
 *
 * $SYNTAX$
 * WoM( [dDate] ) --> nWeekOfMonth
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The week of the month, from 1 to 6. 0 for an empty date.
 *
 * $DESCRIPTION$
 * WoM() counts the rows of a wall calendar. The first of the month is in
 * week 1 and each Monday begins a new week.
 *
 * $NOTES$
 * Week 1 can be short. When the month begins on Sunday, it has one day.
 *
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * WoM( SToD( "20261101" ) ) OK
 * WoM( SToD( "20261102" ) ) OK
 * WoM( SToD( "20261130" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BoM(), DoW(), Week()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'WoM( SToD( "20261101" ) ) ', WoM( SToD( "20261101" ) ), 1 )
   Check( 'WoM( SToD( "20261102" ) ) ', WoM( SToD( "20261102" ) ), 2 )
   Check( 'WoM( SToD( "20261130" ) ) ', WoM( SToD( "20261130" ) ), 6 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
