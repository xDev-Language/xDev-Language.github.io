/*
 * $DOC$
 * $NAME$
 * BitIsSet()
 *
 * $ONELINER$
 * Test one bit of an integer
 *
 * $SYNTAX$
 * BitIsSet( nInteger, nPosition ) --> lBitIsSet
 *
 * $ARGUMENTS$
 * `nInteger`: the number.
 *
 * `nPosition`: the bit to test, from 0 to 63. Bit 0 is the lowest bit, bit
 * 63 is the sign bit.
 *
 * $RETURNS$
 * .T. when the bit is 1, .F. when it is 0.
 *
 * $DESCRIPTION$
 * BitIsSet() tests a bit by its position, without building a mask for
 * BitAnd(): BitIsSet( n, 2 ) is the same test as BitAnd( n, 4 ) != 0.
 *
 * The number is taken as a signed 64-bit integer, so a negative number has
 * all its high bits set and bit 63 tells whether the number is negative.
 *
 * The decimals of both arguments are cut off toward zero, with no error.
 * BitIsSet( 5.9, 0 ) tests 5, BitIsSet( 4, 2.9 ) tests bit 2. The cut is
 * done before the range check, so a position of -0.5 counts as 0.
 *
 * BitSet() and BitReset() change a bit with the same numbering. Further
 * arguments are ignored and not checked.
 *
 * $NOTES$
 * The bits are counted from 0. IsBit() counts them from 1 and works with
 * 32 bits only: IsBit( n, 1 ) is BitIsSet( n, 0 ).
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
 * BitSet(), BitReset(), BitAnd(), BitShift(), BitToC(), IsBit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   /* 5 is 101 in binary */
   s_Check( 'Bit 0 of 5', BitIsSet( 5, 0 ), .T. )
   s_Check( 'Bit 1 of 5', BitIsSet( 5, 1 ), .F. )
   s_Check( 'Bit 2 of 5', BitIsSet( 5, 2 ), .T. )
   s_Check( 'Bit 3 of 5', BitIsSet( 5, 3 ), .F. )
   s_Check( 'Zero has no bit set', BitIsSet( 0, 0 ), .F. )
   s_Check( 'Bit 62', BitIsSet( 4611686018427387904, 62 ), .T. )
   s_Check( 'Same as BitAnd()', BitIsSet( 1000, 3 ), BitAnd( 1000, 8 ) != 0 )
   s_Check( 'Bit set by BitSet()', BitIsSet( BitSet( 0, 40 ), 40 ), .T. )

   // A negative number has all its high bits set
   s_Check( 'Sign bit of -1', BitIsSet( -1, 63 ), .T. )
   s_Check( 'Sign bit of 1', BitIsSet( 1, 63 ), .F. )
   s_Check( 'Bit 0 of -2', BitIsSet( -2, 0 ), .F. )
   s_Check( 'Bit 40 of -2', BitIsSet( -2, 40 ), .T. )

   // The decimals are cut off toward zero
   s_Check( 'Decimals of the number cut off', BitIsSet( 5.9, 1 ), .F. )
   s_Check( 'Decimals of the position cut off', BitIsSet( 4, 2.9 ), .T. )
   s_Check( 'Position -0.5 counts as 0', BitIsSet( 1, -0.5 ), .T. )
   s_Check( 'Third argument ignored', BitIsSet( 1, 0, "x" ), .T. )

   s_Check( 'Expected argument error: position 64', s_ErrorCode( {|| BitIsSet( 0, 64 ) } ), 1102 )
   s_Check( 'Expected argument error: position -1', s_ErrorCode( {|| BitIsSet( 0, -1 ) } ), 1102 )
   s_Check( 'Expected argument error: too large', s_ErrorCode( {|| BitIsSet( 1e30, 0 ) } ), 1102 )
   s_Check( 'Expected argument error: string', s_ErrorCode( {|| BitIsSet( "5", 0 ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| BitIsSet( 5, NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing position', s_ErrorCode( {|| BitIsSet( 5 ) } ), 1102 )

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
