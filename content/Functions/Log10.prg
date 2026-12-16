/*
 * $DOC$
 * $NAME$
 * Log10()
 *
 * $ONELINER$
 * Calculate the base-10 logarithm
 *
 * $SYNTAX$
 * Log10( nValue ) --> nLogarithm
 *
 * $ARGUMENTS$
 * `nValue`: a number greater than 0.
 *
 * $RETURNS$
 * The power to which 10 must be raised to give `nValue`.
 *
 * $DESCRIPTION$
 * `Log10( 100 )` is 2, because 10 ^ 2 = 100. `10 ^ nLogarithm` is the
 * reverse.
 *
 * The number of digits of a whole number is `Int( Log10( nValue ) ) + 1`.
 *
 * $NOTES$
 * 0 or a negative number raises an error.
 *
 * Log() calculates the natural logarithm.
 *
 * `nValue` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Log10( 100 )           OK
 * Log10( 1 )             OK
 * Log10( 0.01 )          OK
 * Round( Log10( 2 ), 6 ) OK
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

   Check( 'Log10( 100 )           ', Log10( 100 ), 2 )
   Check( 'Log10( 1 )             ', Log10( 1 ), 0 )
   Check( 'Log10( 0.01 )          ', Log10( 0.01 ), -2 )
   Check( 'Round( Log10( 2 ), 6 ) ', Round( Log10( 2 ), 6 ), 0.30103 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
