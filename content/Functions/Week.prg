/*
 * $DOC$
 * $NAME$
 * Week()
 *
 * $ONELINER$
 * Calculate the numeric calendar week from a date
 *
 * $SYNTAX$
 * Week( [dDate] ) --> nWeekOfYear
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The number of the week, from 1 to 53. 0 for an empty date.
 *
 * $DESCRIPTION$
 * Week() counts the weeks as the ISO 8601 standard does. A week begins on
 * Monday. Week 1 is the one with the first Thursday of the year.
 *
 * $NOTES$
 * The first days of January can belong to the last week of the old year, and
 * the last days of December to week 1 of the new one. So 1 January 2027 is
 * in week 53.
 *
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Week( SToD( "20261102" ) ) OK
 * Week( SToD( "20270101" ) ) OK
 * Week( SToD( "20241230" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DoW(), DoY(), WoM()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Week( SToD( "20261102" ) ) ', Week( SToD( "20261102" ) ), 45 )
   Check( 'Week( SToD( "20270101" ) ) ', Week( SToD( "20270101" ) ), 53 )
   Check( 'Week( SToD( "20241230" ) ) ', Week( SToD( "20241230" ) ), 1 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
