/*
 * $DOC$
 * $NAME$
 * DMY()
 *
 * $ONELINER$
 * Format a date as "dd. Month yyyy"
 *
 * $SYNTAX$
 * DMY( [dDate], [lPeriod] ) --> cDate
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * `lPeriod`: `.T.` writes a period after the day. The default is `.F.`.
 *
 * $RETURNS$
 * The date as day, English month name and year. An empty string for an empty
 * date.
 *
 * $DESCRIPTION$
 * DMY() writes a date for people to read, as in `"2 November 2026"`.
 * SetCentury() decides whether the year has four digits or two.
 *
 * $NOTES$
 * `DMY( .T. )` is today with the period. The date can be left out.
 *
 * `dDate` that is not a date, or `lPeriod` that is not a logical value,
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * DMY( SToD( "20261102" ) )      OK
 * DMY( SToD( "20261102" ) )      OK
 * DMY( SToD( "20261102" ), .T. ) OK
 * DMY( .T. )                     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CMonth(), DToC(), MDY(), SetCentury()
 *
 * $DOCEND$
 */


PROCEDURE Main()

   Check( 'DMY( SToD( "20261102" ) )      ', DMY( SToD( "20261102" ) ), "2 November 26" )

   SetCentury( .T. )

   Check( 'DMY( SToD( "20261102" ) )      ', DMY( SToD( "20261102" ) ), "2 November 2026" )
   Check( 'DMY( SToD( "20261102" ), .T. ) ', DMY( SToD( "20261102" ), .T. ), "2. November 2026" )
   Check( 'DMY( .T. )                     ', DMY( .T. ), DMY( Date(), .T. ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
