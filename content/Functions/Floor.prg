/*
 * $DOC$
 * $NAME$
 * Floor()
 *
 * $ONELINER$
 * Round a number toward negative infinity
 *
 * $SYNTAX$
 * Floor( nValue ) --> nInteger
 *
 * $ARGUMENTS$
 * `nValue`: any number.
 *
 * $RETURNS$
 * The largest whole number that is not greater than `nValue`.
 *
 * $DESCRIPTION$
 * Floor() rounds down. Use it to count what fits: `Floor( 25 / 10 )` full
 * boxes of 10 are made from 25 items, which is 2.
 *
 * $NOTES$
 * Down means toward smaller numbers, also below zero: `Floor( -1.1 )` is -2.
 * Int() only cuts off the fraction, so `Int( -1.1 )` is -1.
 *
 * `nValue` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Floor( 1.9 )  OK
 * Floor( 1.1 )  OK
 * Floor( 0.9 )  OK
 * Floor( -0.1 ) OK
 * Floor( -0.9 ) OK
 * Floor( -1.1 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Ceiling(), Int(), Round()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Floor( 1.9 )  ', Floor( 1.9 ), 1 )
   Check( 'Floor( 1.1 )  ', Floor( 1.1 ), 1 )
   Check( 'Floor( 0.9 )  ', Floor( 0.9 ), 0 )
   Check( 'Floor( -0.1 ) ', Floor( -0.1 ), -1 )
   Check( 'Floor( -0.9 ) ', Floor( -0.9 ), -1 )
   Check( 'Floor( -1.1 ) ', Floor( -1.1 ), -2 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
