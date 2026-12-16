/*
 * $DOC$
 * $NAME$
 * BitXor()
 *
 * $ONELINER$
 * Join two integers with a bitwise exclusive OR
 *
 * $SYNTAX$
 * BitXor( nInteger1, nInteger2 ) --> nResult
 *
 * $ARGUMENTS$
 * `nInteger1`: the first number.
 *
 * `nInteger2`: the second number.
 *
 * $RETURNS$
 * A signed 64-bit integer. A bit of the result is 1 when it is 1 in exactly
 * one of the numbers.
 *
 * $DESCRIPTION$
 * Use BitXor() to flip the bits of a mask. Applying the same mask twice
 * gives the original number back. BitXor( n, n ) is always 0.
 *
 * Both numbers are taken as signed 64-bit integers. A negative number has
 * all its high bits set, so BitXor( -1, n ) gives the same result as
 * BitNot( n ). The result is negative when exactly one of the numbers is
 * negative.
 *
 * The decimals of both numbers are cut off toward zero, with no error.
 * BitXor( 6.5, 3 ) works with 6.
 *
 * BitXor() takes exactly two numbers. Further arguments are ignored and not
 * checked. To join more numbers, nest the calls.
 *
 * $NOTES$
 * A missing argument, an argument that is not a number, or a number outside
 * the signed 64-bit range raises argument error 1102.
 *
 * NumXor() also accepts strings of hex digits and gives -1 instead of
 * raising an error.
 *
 * The example deliberately calls the function with invalid arguments.
 * These calls must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues. A missing or different error fails
 * the check labelled 'Expected argument error'.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BitAnd(), BitOr(), BitNot(), NumXor()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   /* 1100 XOR 1010 = 0110 */
   s_Check( 'Different bits', BitXor( 12, 10 ), 6 )
   s_Check( 'Same number gives 0', BitXor( 1000, 1000 ), 0 )
   s_Check( 'Mask applied twice', BitXor( BitXor( 1000, 77 ), 77 ), 1000 )
   s_Check( 'Flip the low byte', BitXor( 1000, 255 ), 791 )
   s_Check( 'Minus one is BitNot()', BitXor( -1, 5 ), BitNot( 5 ) )
   s_Check( 'One negative number', BitXor( -1, 5 ), -6 )
   s_Check( 'Two negative numbers', BitXor( -8, -3 ), 5 )
   s_Check( 'Whole number with decimals', BitXor( 6.0, 3 ), 5 )
   s_Check( 'Third argument ignored', BitXor( 1, 2, 4 ), 3 )

   // The decimals are cut off toward zero
   s_Check( 'Decimals cut off', BitXor( 6.5, 3.9 ), 5 )
   s_Check( 'Cut toward zero', BitXor( -1.9, 5 ), -6 )

   s_Check( 'Expected argument error: too large', s_ErrorCode( {|| BitXor( 1e30, 3 ) } ), 1102 )
   s_Check( 'Expected argument error: string', s_ErrorCode( {|| BitXor( "6", 3 ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| BitXor( 6, NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing argument', s_ErrorCode( {|| BitXor( 6 ) } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
