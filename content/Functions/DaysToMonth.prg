/*
 * $DOC$
 * $NAME$
 * DaysToMonth()
 *
 * $ONELINER$
 * Return the number of days from the first of January to the beginning of a month
 *
 * $SYNTAX$
 * DaysToMonth( nMonth, [lLeapYear] ) --> nDays
 *
 * $ARGUMENTS$
 * `nMonth`: the number of a month, from 1 to 12.
 *
 * `lLeapYear`: `.T.` for a leap year. The default is `.F.`.
 *
 * $RETURNS$
 * The number of days before the month. 0 for January and for a month outside
 * 1 to 12.
 *
 * $DESCRIPTION$
 * DaysToMonth() adds the lengths of all the earlier months of the year. For
 * March it is 31 + 28 = 59, or 60 in a leap year.
 *
 * $NOTES$
 * `nMonth` that is not a number, or `lLeapYear` that is not a logical value,
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * DaysToMonth( 1 )      OK
 * DaysToMonth( 3 )      OK
 * DaysToMonth( 3, .T. ) OK
 * DaysToMonth( 12 )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DaysInMonth(), DoY(), IsLeap()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'DaysToMonth( 1 )      ', DaysToMonth( 1 ), 0 )
   Check( 'DaysToMonth( 3 )      ', DaysToMonth( 3 ), 59 )
   Check( 'DaysToMonth( 3, .T. ) ', DaysToMonth( 3, .T. ), 60 )
   Check( 'DaysToMonth( 12 )     ', DaysToMonth( 12 ), 334 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
