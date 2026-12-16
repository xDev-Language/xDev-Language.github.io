/*
 * $DOC$
 * $NAME$
 * BitRotate()
 *
 * $ONELINER$
 * Rotate the bits of an integer: a positive nRotate rotates to the left, a negative one to the right
 *
 * $SYNTAX$
 * BitRotate( nInteger, nRotate, [nBits] ) --> nResult
 *
 * $ARGUMENTS$
 * `nInteger`: the number.
 *
 * `nRotate`: how many places. A positive number rotates to the left, a
 * negative one to the right.
 *
 * `nBits`: how many of the lowest bits take part, from 1 to 64. The default
 * is 64.
 *
 * $RETURNS$
 * The number after the rotation.
 *
 * $DESCRIPTION$
 * The bits that leave on one side come back on the other one, so none is
 * lost. BitShift() puts zeros there instead.
 *
 * With `nBits` only that many bits turn and the higher ones stay as they
 * are. Use 8 for a byte, 16 or 32 for shorter numbers.
 *
 * $NOTES$
 * The decimals of the arguments are cut off toward zero, with no error.
 *
 * `nInteger` or `nRotate` that is not a number in the signed 64-bit range,
 * or `nBits` outside 1 to 64, raises argument error 1102.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * BitRotate( 1, 3 )                       OK
 * BitRotate( 8, -3 )                      OK
 * BitRotate( 1, -1 ) == BitShift( 1, 63 ) OK
 * BitRotate( 255, 2 )                     OK
 * BitRotate( 255, -2 )                    OK
 * BitRotate( 10352, 3, 16 )               OK
 * BitRotate( 10352, 3, 8 )                OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BitShift(), CharRLL(), CharRLR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'BitRotate( 1, 3 )                       ', BitRotate( 1, 3 ), 8 )
   Check( 'BitRotate( 8, -3 )                      ', BitRotate( 8, -3 ), 1 )
   Check( 'BitRotate( 1, -1 ) == BitShift( 1, 63 ) ', BitRotate( 1, -1 ) == BitShift( 1, 63 ), .T. )
   Check( 'BitRotate( 255, 2 )                     ', BitRotate( 255, 2 ), 1020 )
   Check( 'BitRotate( 255, -2 )                    ', BitRotate( 255, -2 ), -4611686018427387841 )
   Check( 'BitRotate( 10352, 3, 16 )               ', BitRotate( 10352, 3, 16 ), 17281 )
   Check( 'BitRotate( 10352, 3, 8 )                ', BitRotate( 10352, 3, 8 ), 10371 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
