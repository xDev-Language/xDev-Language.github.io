/*
 * $DOC$
 * $NAME$
 * Periods()
 *
 * $ONELINER$
 * Calculate the duration for paying back a loan at fixed interest rate and payments
 *
 * $SYNTAX$
 * Periods( nLoan, nPayBack, nInterestRate ) --> nDuration
 *
 * $ARGUMENTS$
 * `nLoan`: the amount of the loan.
 *
 * `nPayBack`: the amount paid in each period.
 *
 * `nInterestRate`: the interest rate of one period. 1 means 100 percent.
 *
 * $RETURNS$
 * The number of periods needed to pay the loan back. -1 when it is never
 * paid back.
 *
 * $DESCRIPTION$
 * Periods() tells how long a loan lasts when the payment is fixed. The
 * result has a fraction: 21.86 means 21 full payments and a smaller one.
 * Ceiling() gives the number of payments.
 *
 * The rate must be for the same period as the payments. For 9.5 percent a
 * year and monthly payments it is `0.095 / 12`.
 *
 * $NOTES$
 * A payment that only covers the interest, or less, never ends the loan.
 * Then the result is -1.
 *
 * An argument that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( Periods( 4000, 200, nMonthlyRate ), 2 ) OK
 * Periods( 1200, 100, 0 )                        OK
 * Periods( 4000, 20, nMonthlyRate )              OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Ceiling(), FV(), PV(), Payment(), Rate()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nMonthlyRate := 0.095 / 12

   Check( 'Round( Periods( 4000, 200, nMonthlyRate ), 2 ) ', Round( Periods( 4000, 200, nMonthlyRate ), 2 ), 21.86 )
   Check( 'Periods( 1200, 100, 0 )                        ', Periods( 1200, 100, 0 ), 12 )
   Check( 'Periods( 4000, 20, nMonthlyRate )              ', Periods( 4000, 20, nMonthlyRate ), -1 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
