/*
 * $DOC$
 * $NAME$
 * BitAnd()
 *
 * $ONELINER$
 * Join two integers with a bitwise AND
 *
 * $SYNTAX$
 * BitAnd( nInteger1, nInteger2 ) --> nResult
 *
 * $ARGUMENTS$
 * `nInteger1`: the first number.
 *
 * `nInteger2`: the second number.
 *
 * $RETURNS$
 * A signed 64-bit integer. A bit of the result is 1 only when it is 1 in
 * both numbers.
 *
 * $DESCRIPTION$
 * Use BitAnd() with a mask to keep some bits and reset the others to 0, or
 * to test a flag: BitAnd( nFlags, 4 ) != 0 is true when bit 2 is set.
 *
 * Both numbers are taken as signed 64-bit integers. A negative number has
 * all its high bits set, so BitAnd( -1, n ) gives n back. The result is
 * negative only when both numbers are negative.
 *
 * The decimals of both numbers are cut off toward zero, with no error.
 * BitAnd( 6.5, 3 ) works with 6.
 *
 * BitAnd() takes exactly two numbers. Further arguments are ignored and not
 * checked. To join more numbers, nest the calls.
 *
 * $NOTES$
 * A missing argument, an argument that is not a number, or a number outside
 * the signed 64-bit range raises argument error 1102.
 *
 * NumAnd() joins any number of arguments, also accepts strings of hex
 * digits and gives -1 instead of raising an error.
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
 * BitOr(), BitXor(), BitNot(), BitReset(), BitShift(), NumAnd()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   /* 1100 AND 1010 = 1000 */
   s_Check( 'Common bits', BitAnd( 12, 10 ), 8 )
   s_Check( 'Mask the low byte', BitAnd( 1000, 255 ), 232 )
   s_Check( 'Test a flag', BitAnd( 13, 4 ) != 0, .T. )
   s_Check( 'Negative number', BitAnd( -1, 255 ), 255 )
   s_Check( 'Two negative numbers', BitAnd( -8, -3 ), -8 )
   s_Check( 'Large number', BitAnd( 9223372036854775807, -2 ), 9223372036854775806 )
   s_Check( 'Whole number with decimals', BitAnd( 6.0, 3 ), 2 )
   s_Check( 'Nested calls', BitAnd( BitAnd( 15, 7 ), 3 ), 3 )
   s_Check( 'Third argument ignored', BitAnd( 7, 3, 1 ), 3 )

   // The decimals are cut off toward zero
   s_Check( 'Decimals cut off', BitAnd( 6.5, 3.9 ), 2 )
   s_Check( 'Cut toward zero', BitAnd( -1.9, 255 ), 255 )

   s_Check( 'Expected argument error: too large', s_ErrorCode( {|| BitAnd( 1e30, 3 ) } ), 1102 )
   s_Check( 'Expected argument error: string', s_ErrorCode( {|| BitAnd( "6", 3 ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| BitAnd( 6, NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing argument', s_ErrorCode( {|| BitAnd( 6 ) } ), 1102 )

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
