/*
 * $DOC$
 * $NAME$
 * Payment()
 *
 * $ONELINER$
 * Calculate a periodical payment for loans
 *
 * $SYNTAX$
 * Payment( nLoan, nInterestRate, nPeriods ) --> nPayment
 *
 * $ARGUMENTS$
 * `nLoan`: the amount of the loan.
 *
 * `nInterestRate`: the interest rate of one period. 1 means 100 percent.
 *
 * `nPeriods`: the number of payments.
 *
 * $RETURNS$
 * The amount to pay in each period.
 *
 * $DESCRIPTION$
 * Payment() calculates a loan paid back in equal parts, each at the end of a
 * period. A part holds the interest and some of the loan.
 *
 * The rate must be for the same period as the payments. For 10 percent a
 * year and monthly payments it is `0.1 / 12`.
 *
 * $NOTES$
 * The result is not rounded. Use Round() with 2 places for money.
 *
 * 0 periods raise an error.
 *
 * An argument that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( Payment( 2000, nMonthlyRate, 24 ), 2 ) OK
 * Payment( 1200, 0, 12 )                        OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * FV(), PV(), Periods(), Rate()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nMonthlyRate := 0.1 / 12

   Check( 'Round( Payment( 2000, nMonthlyRate, 24 ), 2 ) ', Round( Payment( 2000, nMonthlyRate, 24 ), 2 ), 92.29 )
   Check( 'Payment( 1200, 0, 12 )                        ', Payment( 1200, 0, 12 ), 100 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
