/*
 * $DOC$
 * $NAME$
 * BitShift()
 *
 * $ONELINER$
 * Shift the bits of an integer to the left or to the right
 *
 * $SYNTAX$
 * BitShift( nInteger, nShift ) --> nResult
 *
 * $ARGUMENTS$
 * `nInteger`: the number.
 *
 * `nShift`: the number of bit positions. A positive value shifts to the
 * left, a negative value shifts to the right, 0 leaves the number unchanged.
 *
 * $RETURNS$
 * A signed 64-bit integer: the bits of `nInteger` moved by `nShift`
 * positions.
 *
 * $DESCRIPTION$
 * A shift to the left by n positions multiplies the number by 2 to the
 * power n, as long as no bit leaves the 64 bits: BitShift( 3, 4 ) is 48.
 * Bits shifted out at the high end are lost, so a bit that reaches position
 * 63 makes the result negative.
 *
 * A shift to the right moves the bits down and fills the high end with 0
 * bits (a logical shift). The sign bit is not copied. For a number from 0 up
 * a shift by n positions divides by 2 to the power n without the remainder:
 * BitShift( 100, -3 ) is 12. A negative number becomes a large positive
 * one: BitShift( -1, -1 ) is 9223372036854775807.
 *
 * The number is taken as a signed 64-bit integer, so a negative number has
 * all its high bits set.
 *
 * $NOTES$
 * A shift of 64 or more positions in either direction gives 0, for every
 * number, no error is raised.
 *
 * The decimals of both arguments are cut off toward zero, with no error.
 * BitShift( 5.9, 1 ) shifts 5, BitShift( 1, 2.9 ) shifts by 2 and
 * BitShift( 16, -1.9 ) shifts by -1. Further arguments are ignored and not
 * checked.
 *
 * BitRotate() moves the bits that leave one end back in at the other end.
 *
 * A missing argument, an argument that is not a number, or a number outside
 * the signed 64-bit range raises argument error 1102.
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
 * BitRotate(), BitAnd(), BitOr(), BitSet(), BitIsSet(), BitNot()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   // A positive shift moves the bits to the left
   s_Check( 'Shift left by 1', BitShift( 1, 1 ), 2 )
   s_Check( 'Shift left by 4', BitShift( 3, 4 ), 48 )
   s_Check( 'No shift', BitShift( 1000, 0 ), 1000 )
   s_Check( 'Into bit 62', BitShift( 1, 62 ), 4611686018427387904 )
   s_Check( 'Into the sign bit', BitShift( 1, 63 ) < 0, .T. )
   s_Check( 'High bits lost', BitShift( 4611686018427387904, 2 ), 0 )
   s_Check( 'Negative number to the left', BitShift( -8, 1 ), -16 )

   // A negative shift moves the bits to the right and fills with 0
   s_Check( 'Shift right by 3', BitShift( 100, -3 ), 12 )
   s_Check( 'Low bits lost', BitShift( 1, -1 ), 0 )
   s_Check( 'Sign bit not copied', BitShift( -1, -1 ), 9223372036854775807 )
   s_Check( 'Negative number to the right', BitShift( -8, -60 ), 15 )

   // 64 positions or more give 0
   s_Check( 'Left by 64', BitShift( 1, 64 ), 0 )
   s_Check( 'Right by 64', BitShift( -1, -64 ), 0 )
   s_Check( 'Left by 1000', BitShift( -1, 1000 ), 0 )

   // The decimals are cut off toward zero
   s_Check( 'Decimals of the number cut off', BitShift( 5.9, 1 ), 10 )
   s_Check( 'Decimals of the shift cut off', BitShift( 1, 2.9 ), 4 )
   s_Check( 'Negative shift cut toward zero', BitShift( 16, -1.9 ), 8 )
   s_Check( 'Shift -0.5 counts as 0', BitShift( 7, -0.5 ), 7 )

   s_Check( 'Expected argument error: too large', s_ErrorCode( {|| BitShift( 1e30, 1 ) } ), 1102 )
   s_Check( 'Expected argument error: string', s_ErrorCode( {|| BitShift( "8", 1 ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| BitShift( 8, NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing shift', s_ErrorCode( {|| BitShift( 8 ) } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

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
