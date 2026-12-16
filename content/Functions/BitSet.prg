/*
 * $DOC$
 * $NAME$
 * BitSet()
 *
 * $ONELINER$
 * Set one bit of an integer to 1
 *
 * $SYNTAX$
 * BitSet( nInteger, nPosition ) --> nResult
 *
 * $ARGUMENTS$
 * `nInteger`: the number.
 *
 * `nPosition`: the bit to set, from 0 to 63. Bit 0 is the lowest bit, bit
 * 63 is the sign bit.
 *
 * $RETURNS$
 * A signed 64-bit integer: `nInteger` with the bit set to 1. When the bit is
 * already 1, the number comes back unchanged.
 *
 * $DESCRIPTION$
 * BitSet() sets a bit by its position, without building a mask for BitOr().
 * Setting bit 63 makes the result negative.
 *
 * The number is taken as a signed 64-bit integer, so a negative number has
 * all its high bits set.
 *
 * The decimals of both arguments are cut off toward zero, with no error.
 * BitSet( 8.9, 0 ) works with 8, BitSet( 0, 2.9 ) sets bit 2. The cut is
 * done before the range check, so a position of -0.5 counts as 0.
 *
 * BitIsSet() tests a bit with the same numbering. Further arguments are
 * ignored and not checked.
 *
 * $NOTES$
 * The bits are counted from 0. SetBit() counts them from 1 and works with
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
 * BitReset(), BitIsSet(), BitOr(), SetBit(), IsBit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Lowest bit', BitSet( 0, 0 ), 1 )
   s_Check( 'Bit 3', BitSet( 0, 3 ), 8 )
   s_Check( 'Add a bit', BitSet( 1, 4 ), 17 )
   s_Check( 'Bit already set', BitSet( 8, 3 ), 8 )
   s_Check( 'Bit 62', BitSet( 0, 62 ), 4611686018427387904 )
   s_Check( 'Bit 63 is the sign bit', BitSet( 0, 63 ) < 0, .T. )
   s_Check( 'Same as BitOr()', BitSet( 1000, 4 ), BitOr( 1000, 16 ) )
   s_Check( 'Negative number', BitSet( -8, 0 ), -7 )
   s_Check( 'Decimals of the number cut off', BitSet( 8.9, 0 ), 9 )
   s_Check( 'Cut toward zero', BitSet( -8.9, 0 ), -7 )
   s_Check( 'Decimals of the position cut off', BitSet( 0, 2.9 ), 4 )

   s_Check( 'Expected argument error: position 64', s_ErrorCode( {|| BitSet( 0, 64 ) } ), 1102 )
   s_Check( 'Expected argument error: position -1', s_ErrorCode( {|| BitSet( 0, -1 ) } ), 1102 )
   s_Check( 'Expected argument error: too large', s_ErrorCode( {|| BitSet( 1e30, 0 ) } ), 1102 )
   s_Check( 'Expected argument error: string', s_ErrorCode( {|| BitSet( "8", 0 ) } ), 1102 )
   s_Check( 'Expected argument error: missing position', s_ErrorCode( {|| BitSet( 8 ) } ), 1102 )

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
