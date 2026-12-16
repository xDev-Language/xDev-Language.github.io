/*
 * $DOC$
 * $NAME$
 * DaysInMonth()
 *
 * $ONELINER$
 * Return the number of days in a month
 *
 * $SYNTAX$
 * DaysInMonth( nMonth, [lLeapYear] ) --> nDaysInMonth
 *
 * $ARGUMENTS$
 * `nMonth`: the number of a month, from 1 to 12.
 *
 * `lLeapYear`: `.T.` for a leap year. The default is `.F.`.
 *
 * $RETURNS$
 * The number of days, from 28 to 31. 0 for a month outside 1 to 12.
 *
 * $DESCRIPTION$
 * DaysInMonth() needs no date. The second argument matters only for
 * February. IsLeap() gives it for a date.
 *
 * $NOTES$
 * For the month of a date LastDayOM() is simpler.
 *
 * `nMonth` that is not a number, or `lLeapYear` that is not a logical value,
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * DaysInMonth( 2 )      OK
 * DaysInMonth( 2, .T. ) OK
 * DaysInMonth( 11 )     OK
 * DaysInMonth( 13 )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DaysToMonth(), IsLeap(), LastDayOM()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'DaysInMonth( 2 )      ', DaysInMonth( 2 ), 28 )
   Check( 'DaysInMonth( 2, .T. ) ', DaysInMonth( 2, .T. ), 29 )
   Check( 'DaysInMonth( 11 )     ', DaysInMonth( 11 ), 30 )
   Check( 'DaysInMonth( 13 )     ', DaysInMonth( 13 ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
