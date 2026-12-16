/*
 * $DOC$
 * $NAME$
 * MDY()
 *
 * $ONELINER$
 * Format a date as "Month dd, yy"
 *
 * $SYNTAX$
 * MDY( [dDate] ) --> cDate
 *
 * $ARGUMENTS$
 * `dDate`: a date. Without it today.
 *
 * $RETURNS$
 * The date as English month name, day, comma and year. An empty string for
 * an empty date.
 *
 * $DESCRIPTION$
 * MDY() writes a date for people to read, as in `"November 2, 2026"`.
 * SetCentury() decides whether the year has four digits or two.
 *
 * $NOTES$
 * `dDate` that is not a date raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * MDY( SToD( "20261102" ) ) OK
 * MDY( SToD( "20261102" ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CMonth(), DMY(), DToC(), SetCentury()
 *
 * $DOCEND$
 */


PROCEDURE Main()

   Check( 'MDY( SToD( "20261102" ) ) ', MDY( SToD( "20261102" ) ), "November 2, 26" )

   SetCentury( .T. )

   Check( 'MDY( SToD( "20261102" ) ) ', MDY( SToD( "20261102" ) ), "November 2, 2026" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
