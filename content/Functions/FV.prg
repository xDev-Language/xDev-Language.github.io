/*
 * $DOC$
 * $NAME$
 * FV()
 *
 * $ONELINER$
 * Calculate the future value of constant, periodic investments
 *
 * $SYNTAX$
 * FV( nInvestment, nInterestRate, nPeriods ) --> nFutureValue
 *
 * $ARGUMENTS$
 * `nInvestment`: the amount paid in each period.
 *
 * `nInterestRate`: the interest rate of one period. 1 means 100 percent.
 *
 * `nPeriods`: the number of periods.
 *
 * $RETURNS$
 * The money saved at the end, with interest.
 *
 * $DESCRIPTION$
 * FV() is the future value. It tells how much you have after paying the same
 * amount again and again, each time at the end of a period.
 *
 * The rate must be for the same period as the payments. For 6 percent a year
 * and monthly payments it is `0.06 / 12`.
 *
 * $NOTES$
 * The result is not rounded. Use Round() with 2 places for money.
 *
 * An argument that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( FV( 150, nMonthlyRate, 36 ), 2 ) OK
 * FV( 100, 0, 12 )                        OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * PV(), Payment(), Periods(), Rate()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nMonthlyRate := 0.06 / 12

   Check( 'Round( FV( 150, nMonthlyRate, 36 ), 2 ) ', Round( FV( 150, nMonthlyRate, 36 ), 2 ), 5900.42 )
   Check( 'FV( 100, 0, 12 )                        ', FV( 100, 0, 12 ), 1200 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
