/*
 * $DOC$
 * $NAME$
 * Rate()
 *
 * $ONELINER$
 * Calculate the interest rate for a loan
 *
 * $SYNTAX$
 * Rate( nLoan, nPayment, nPeriods ) --> nInterestRate
 *
 * $ARGUMENTS$
 * `nLoan`: the amount of the loan.
 *
 * `nPayment`: the amount paid in each period.
 *
 * `nPeriods`: the number of payments.
 *
 * $RETURNS$
 * The interest rate of one period. 1 means 100 percent. -1 when no rate can
 * be found.
 *
 * $DESCRIPTION$
 * Rate() tells what a loan really costs when you know the payments. For
 * monthly payments the result times 12 is the rate of a year, and times 100
 * it is in percent.
 *
 * $NOTES$
 * There is no direct formula for the rate. Rate() comes closer to it step by
 * step, so compare the result after Round().
 *
 * An argument that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( nMonthly * 12, 4 )                 OK
 * Round( Payment( 2500, nMonthly, 36 ), 2 ) OK
 * Rate( 1200, 100, 12 )                     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * FV(), PV(), Payment(), Periods()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nMonthly := Rate( 2500, 86.67, 36 )

   Check( 'Round( nMonthly * 12, 4 )                 ', Round( nMonthly * 12, 4 ), 0.1501 )
   Check( 'Round( Payment( 2500, nMonthly, 36 ), 2 ) ', Round( Payment( 2500, nMonthly, 36 ), 2 ), 86.67 )
   Check( 'Rate( 1200, 100, 12 )                     ', Rate( 1200, 100, 12 ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
