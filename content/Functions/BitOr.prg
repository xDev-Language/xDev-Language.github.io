/*
 * $DOC$
 * $NAME$
 * BitOr()
 *
 * $ONELINER$
 * Join two integers with a bitwise OR
 *
 * $SYNTAX$
 * BitOr( nInteger1, nInteger2 ) --> nResult
 *
 * $ARGUMENTS$
 * `nInteger1`: the first number.
 *
 * `nInteger2`: the second number.
 *
 * $RETURNS$
 * A signed 64-bit integer. A bit of the result is 1 when it is 1 in at
 * least one of the numbers.
 *
 * $DESCRIPTION$
 * Use BitOr() to combine flags or to set the bits of a mask to 1. To set
 * one bit by its position, BitSet() is shorter.
 *
 * Both numbers are taken as signed 64-bit integers. A negative number has
 * all its high bits set, so the result is negative when one of the numbers
 * is negative.
 *
 * The decimals of both numbers are cut off toward zero, with no error.
 * BitOr( 6.5, 1 ) works with 6.
 *
 * BitOr() takes exactly two numbers. Further arguments are ignored and not
 * checked. To join more numbers, nest the calls.
 *
 * $NOTES$
 * A missing argument, an argument that is not a number, or a number outside
 * the signed 64-bit range raises argument error 1102.
 *
 * NumOr() joins any number of arguments, also accepts strings of hex digits
 * and gives -1 instead of raising an error.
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
 * BitAnd(), BitXor(), BitNot(), BitSet(), NumOr()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   /* 1100 OR 1010 = 1110 */
   s_Check( 'Bits of both numbers', BitOr( 12, 10 ), 14 )
   s_Check( 'Zero changes nothing', BitOr( 1000, 0 ), 1000 )
   s_Check( 'Combine flags', BitOr( BitOr( 1, 4 ), 16 ), 21 )
   s_Check( 'Bits already set', BitOr( 7, 3 ), 7 )
   s_Check( 'Negative number', BitOr( -8, 3 ), -5 )
   s_Check( 'All bits set', BitOr( -1, 255 ), -1 )
   s_Check( 'Large number', BitOr( 9223372036854775806, 1 ), 9223372036854775807 )
   s_Check( 'Whole number with decimals', BitOr( 6.0, 1 ), 7 )
   s_Check( 'Third argument ignored', BitOr( 1, 2, 4 ), 3 )

   // The decimals are cut off toward zero
   s_Check( 'Decimals cut off', BitOr( 6.5, 1.9 ), 7 )
   s_Check( 'Cut toward zero', BitOr( -8.9, 1 ), -7 )

   s_Check( 'Expected argument error: too large', s_ErrorCode( {|| BitOr( 1e30, 1 ) } ), 1102 )
   s_Check( 'Expected argument error: string', s_ErrorCode( {|| BitOr( "6", 1 ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| BitOr( 6, NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing argument', s_ErrorCode( {|| BitOr( 6 ) } ), 1102 )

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
