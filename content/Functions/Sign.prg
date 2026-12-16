/*
 * $DOC$
 * $NAME$
 * Sign()
 *
 * $ONELINER$
 * Convert the sign of a number to a numeric value
 *
 * $SYNTAX$
 * Sign( nNumber ) --> nSign
 *
 * $ARGUMENTS$
 * `nNumber`: any number.
 *
 * $RETURNS$
 * 1 for a number greater than 0, -1 for a number less than 0 and 0 for 0.
 *
 * $DESCRIPTION$
 * Sign() tells on which side of zero a number is. `Sign( nA - nB )` compares
 * two numbers in one step. `Abs( nNumber ) * Sign( nNumber )` is the number
 * again.
 *
 * $NOTES$
 * `nNumber` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Sign( 48335 ) OK
 * Sign( -258 )  OK
 * Sign( 0 )     OK
 * Sign( -0.5 )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Abs(), Int()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Sign( 48335 ) ', Sign( 48335 ), 1 )
   Check( 'Sign( -258 )  ', Sign( -258 ), -1 )
   Check( 'Sign( 0 )     ', Sign( 0 ), 0 )
   Check( 'Sign( -0.5 )  ', Sign( -0.5 ), -1 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
