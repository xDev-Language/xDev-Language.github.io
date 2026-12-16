/*
 * $DOC$
 * $NAME$
 * LastDayOM()
 *
 * $ONELINER$
 * Return the number of days in a month
 *
 * $SYNTAX$
 * LastDayOM( dDate | nMonth ) --> nDaysInMonth
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without an argument today.
 *
 * `nMonth`: the number of a month of this year, from 1 to 12.
 *
 * $RETURNS$
 * The number of days in the month, from 28 to 31. 0 for an empty date or a
 * month outside 1 to 12.
 *
 * $DESCRIPTION$
 * The number of days is also the number of the last day. With a date the
 * length of February comes from the year of the date. With a month number it
 * comes from the current year.
 *
 * $NOTES$
 * EoM() gives the last day as a date.
 *
 * An argument that is not a date or a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * LastDayOM( SToD( "20240210" ) ) OK
 * LastDayOM( 11 )                 OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DaysInMonth(), EoM(), IsLeap()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'LastDayOM( SToD( "20240210" ) ) ', LastDayOM( SToD( "20240210" ) ), 29 )
   Check( 'LastDayOM( 11 )                 ', LastDayOM( 11 ), 30 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
