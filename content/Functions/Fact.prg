/*
 * $DOC$
 * $NAME$
 * Fact()
 *
 * $ONELINER$
 * Calculate the factorial of a number
 *
 * $SYNTAX$
 * Fact( nInteger ) --> nFactorial
 *
 * $ARGUMENTS$
 * `nInteger`: a whole number from 0 to 21.
 *
 * $RETURNS$
 * The factorial. -1 for a number outside 0 to 21.
 *
 * $DESCRIPTION$
 * The factorial of 5 is 1 * 2 * 3 * 4 * 5 = 120. It is the number of ways to
 * put five things in a row. The factorial of 0 is 1.
 *
 * $NOTES$
 * Up to 20 the result is an exact integer. The factorial of 21 is too large
 * for one and comes as a floating point number.
 *
 * `nInteger` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Fact( 0 )  OK
 * Fact( 1 )  OK
 * Fact( 5 )  OK
 * Fact( 20 ) OK
 * Fact( 21 ) OK
 * Fact( 25 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Exp(), Log()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Fact( 0 )  ', Fact( 0 ), 1 )
   Check( 'Fact( 1 )  ', Fact( 1 ), 1 )
   Check( 'Fact( 5 )  ', Fact( 5 ), 120 )
   Check( 'Fact( 20 ) ', Fact( 20 ), 2432902008176640000 )
   Check( 'Fact( 21 ) ', Fact( 21 ), 51090942171709440000 )
   Check( 'Fact( 25 ) ', Fact( 25 ), -1 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
