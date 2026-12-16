/*
 * $DOC$
 * $NAME$
 * PV()
 *
 * $ONELINER$
 * Calculate the present value of future capital, based on periodic investments
 *
 * $SYNTAX$
 * PV( nInvestment, nInterestRate, nPeriods ) --> nPresentValue
 *
 * $ARGUMENTS$
 * `nInvestment`: the amount paid in each period.
 *
 * `nInterestRate`: the interest rate of one period. 1 means 100 percent.
 *
 * `nPeriods`: the number of periods.
 *
 * $RETURNS$
 * The value of all the payments today.
 *
 * $DESCRIPTION$
 * PV() is the present value. It tells how large a loan you can take when you
 * can pay `nInvestment` in each period.
 *
 * The rate must be for the same period as the payments. For 9.5 percent a
 * year and monthly payments it is `0.095 / 12`.
 *
 * $NOTES$
 * The result is not rounded. Use Round() with 2 places for money.
 *
 * An argument that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( PV( 175, nMonthlyRate, 24 ), 2 ) OK
 * Round( PV( 175, 0.095, 2 ), 2 )         OK
 * PV( 100, 0, 12 )                        OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * FV(), Payment(), Periods(), Rate()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nMonthlyRate := 0.095 / 12

   Check( 'Round( PV( 175, nMonthlyRate, 24 ), 2 ) ', Round( PV( 175, nMonthlyRate, 24 ), 2 ), 3811.43 )
   Check( 'Round( PV( 175, 0.095, 2 ), 2 )         ', Round( PV( 175, 0.095, 2 ), 2 ), 305.77 )
   Check( 'PV( 100, 0, 12 )                        ', PV( 100, 0, 12 ), 1200 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
