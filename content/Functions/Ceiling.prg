/*
 * $DOC$
 * $NAME$
 * Ceiling()
 *
 * $ONELINER$
 * Round a number toward positive infinity
 *
 * $SYNTAX$
 * Ceiling( nValue ) --> nInteger
 *
 * $ARGUMENTS$
 * `nValue`: any number.
 *
 * $RETURNS$
 * The smallest whole number that is not less than `nValue`.
 *
 * $DESCRIPTION$
 * Ceiling() rounds up. Use it to count full packages: 25 items in boxes of
 * 10 need `Ceiling( 25 / 10 )` boxes, which is 3.
 *
 * $NOTES$
 * Up means toward larger numbers, also below zero: `Ceiling( -1.1 )` is -1.
 *
 * `nValue` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Ceiling( 1.9 )  OK
 * Ceiling( 1.1 )  OK
 * Ceiling( 0.9 )  OK
 * Ceiling( -0.1 ) OK
 * Ceiling( -0.9 ) OK
 * Ceiling( -1.1 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Floor(), Int(), Round()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Ceiling( 1.9 )  ', Ceiling( 1.9 ), 2 )
   Check( 'Ceiling( 1.1 )  ', Ceiling( 1.1 ), 2 )
   Check( 'Ceiling( 0.9 )  ', Ceiling( 0.9 ), 1 )
   Check( 'Ceiling( -0.1 ) ', Ceiling( -0.1 ), 0 )
   Check( 'Ceiling( -0.9 ) ', Ceiling( -0.9 ), 0 )
   Check( 'Ceiling( -1.1 ) ', Ceiling( -1.1 ), -1 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
