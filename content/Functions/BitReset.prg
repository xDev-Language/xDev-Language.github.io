/*
 * $DOC$
 * $NAME$
 * BitReset()
 *
 * $ONELINER$
 * Set one bit of an integer to 0
 *
 * $SYNTAX$
 * BitReset( nInteger, nPosition ) --> nResult
 *
 * $ARGUMENTS$
 * `nInteger`: the number.
 *
 * `nPosition`: the bit to reset, from 0 to 63. Bit 0 is the lowest bit,
 * bit 63 is the sign bit.
 *
 * $RETURNS$
 * A signed 64-bit integer: `nInteger` with the bit set to 0. When the bit is
 * already 0, the number comes back unchanged.
 *
 * $DESCRIPTION$
 * BitReset() resets a bit by its position, without building a mask.
 * BitReset( n, nPosition ) gives the same result as
 * BitAnd( n, BitNot( BitSet( 0, nPosition ) ) ).
 *
 * The number is taken as a signed 64-bit integer, so a negative number has
 * all its high bits set. Resetting bit 63 of a negative number makes it
 * positive.
 *
 * The decimals of both arguments are cut off toward zero, with no error.
 * BitReset( 15.7, 0 ) works with 15, BitReset( 15, 1.9 ) resets bit 1. The
 * cut is done before the range check, so a position of -0.5 counts as 0.
 *
 * BitIsSet() tests a bit with the same numbering. Further arguments are
 * ignored and not checked.
 *
 * $NOTES$
 * The bits are counted from 0. ClearBit() counts them from 1 and works with
 * 32 bits only.
 *
 * A missing argument, an argument that is not a number, a number outside
 * the signed 64-bit range, or a position outside 0 to 63 raises argument
 * error 1102.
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
 * BitSet(), BitAnd(), BitNot(), ClearBit(), IsBit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Lowest bit', BitReset( 15, 0 ), 14 )
   s_Check( 'Bit 3', BitReset( 15, 3 ), 7 )
   s_Check( 'Bit already 0', BitReset( 8, 0 ), 8 )
   s_Check( 'Same as a mask', BitReset( 1000, 3 ), BitAnd( 1000, BitNot( 8 ) ) )
   s_Check( 'Negative number', BitReset( -1, 0 ), -2 )
   s_Check( 'Sign bit of minus one', BitReset( -1, 63 ), 9223372036854775807 )
   s_Check( 'Sign bit only', BitReset( BitSet( 0, 63 ), 63 ), 0 )
   s_Check( 'Decimals of the number cut off', BitReset( 15.7, 0 ), 14 )
   s_Check( 'Decimals of the position cut off', BitReset( 15, 1.9 ), 13 )

   s_Check( 'Expected argument error: position 64', s_ErrorCode( {|| BitReset( 15, 64 ) } ), 1102 )
   s_Check( 'Expected argument error: position -1', s_ErrorCode( {|| BitReset( 15, -1 ) } ), 1102 )
   s_Check( 'Expected argument error: too large', s_ErrorCode( {|| BitReset( 1e30, 0 ) } ), 1102 )
   s_Check( 'Expected argument error: string', s_ErrorCode( {|| BitReset( "15", 0 ) } ), 1102 )
   s_Check( 'Expected argument error: missing position', s_ErrorCode( {|| BitReset( 15 ) } ), 1102 )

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
