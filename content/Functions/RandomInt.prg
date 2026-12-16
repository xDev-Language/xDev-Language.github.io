/*
 * $DOC$
 * $NAME$
 * RandomInt()
 *
 * $ONELINER$
 * Generate a random integer between two limits
 *
 * $SYNTAX$
 * RandomInt() --> nRandomInteger
 * RandomInt( nMaxLimit ) --> nRandomInteger
 * RandomInt( nMinLimit, nMaxLimit ) --> nRandomInteger
 *
 * $ARGUMENTS$
 * `nMinLimit`: the lower limit, 1 when only one argument is given.
 *
 * `nMaxLimit`: the upper limit.
 *
 * $RETURNS$
 * A random integer from `nMinLimit` to `nMaxLimit`, both limits included.
 *
 * $DESCRIPTION$
 * RandomInt() returns a whole number in a closed range:
 *
 * - RandomInt() gives 0 or 1.
 * - RandomInt( 6 ) gives 1 to 6, like a die.
 * - RandomInt( 5, 10 ) gives 5 to 10.
 * - RandomInt( 10, 5 ) also gives 5 to 10: the limits may come in either
 *   order.
 * - RandomInt( 5, 5 ) always gives 5.
 *
 * With one argument the range runs from 1 to `nMaxLimit` in either
 * direction, so RandomInt( 0 ) gives 0 or 1 and RandomInt( -3 ) gives -3 to
 * 1.
 *
 * A limit with decimals is cut towards zero first, so RandomInt( 2.9 ) gives
 * 1 or 2 and RandomInt( -1.5 ) gives -1 to 1. The limits and the result are
 * 64-bit integers, and the full 64-bit range is allowed.
 *
 * RandomInt() and Random() take their values from one shared SplitMix64
 * generator. The first call seeds it from the current time in nanoseconds,
 * so each run gives different numbers. RandomSeed( nSeed ) starts a
 * repeatable sequence.
 *
 * $NOTES$
 * NIL counts as an omitted argument: RandomInt( NIL ) works as RandomInt()
 * and RandomInt( 6, NIL ) as RandomInt( 6 ). With NIL as `nMinLimit` the
 * lower limit is 1. An argument of another type raises argument error 1102.
 *
 * The value is the remainder of a 64-bit random number divided by the size
 * of the range. For ranges far below 2^64 the bias of this method cannot be
 * measured. The numbers are not suitable for passwords, keys or other
 * security purposes.
 *
 * The example checks every result only by its type and range, over 1000
 * calls. It catches deliberate argument errors and verifies their error
 * codes. A missing or different error fails the check.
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
 * Random(), RandomSeed(), Int()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nFirst

   s_Check( 'RandomInt() is a number', ValType( RandomInt() ), "N" )
   s_Check( 'RandomInt() is 0 or 1', s_All( {|| RandomInt() }, {| n | n == 0 .OR. n == 1 } ), .T. )
   s_Check( 'RandomInt( 6 ) from 1 to 6', s_All( {|| RandomInt( 6 ) }, {| n | n >= 1 .AND. n <= 6 } ), .T. )
   s_Check( 'RandomInt( 5, 10 ) from 5 to 10', s_All( {|| RandomInt( 5, 10 ) }, {| n | n >= 5 .AND. n <= 10 } ), .T. )
   s_Check( 'RandomInt( 10, 5 ) from 5 to 10', s_All( {|| RandomInt( 10, 5 ) }, {| n | n >= 5 .AND. n <= 10 } ), .T. )
   s_Check( 'RandomInt( -10, -5 ) from -10 to -5', s_All( {|| RandomInt( -10, -5 ) }, {| n | n >= -10 .AND. n <= -5 } ), .T. )
   s_Check( 'RandomInt( 5, 5 ) is 5', s_All( {|| RandomInt( 5, 5 ) }, {| n | n == 5 } ), .T. )
   s_Check( 'RandomInt( 1 ) is 1', s_All( {|| RandomInt( 1 ) }, {| n | n == 1 } ), .T. )
   s_Check( 'RandomInt( 0 ) is 0 or 1', s_All( {|| RandomInt( 0 ) }, {| n | n == 0 .OR. n == 1 } ), .T. )
   s_Check( 'RandomInt( -3 ) from -3 to 1', s_All( {|| RandomInt( -3 ) }, {| n | n >= -3 .AND. n <= 1 } ), .T. )
   s_Check( 'RandomInt( 2.9 ) is 1 or 2', s_All( {|| RandomInt( 2.9 ) }, {| n | n == 1 .OR. n == 2 } ), .T. )

   RandomSeed( 2026 )
   nFirst := RandomInt( 1000000 )
   RandomSeed( 2026 )
   s_Check( 'Same seed, same number', RandomInt( 1000000 ), nFirst )

   s_Check( 'Expected argument error: string', s_ErrorCode( {|| RandomInt( "6" ) } ), 1102 )
   s_Check( 'RandomInt( NIL ) is 0 or 1', s_All( {|| RandomInt( NIL ) }, {| n | n == 0 .OR. n == 1 } ), .T. )
   s_Check( 'RandomInt( NIL, 6 ) from 1 to 6', s_All( {|| RandomInt( NIL, 6 ) }, {| n | n >= 1 .AND. n <= 6 } ), .T. )
   s_Check( 'Expected argument error: second', s_ErrorCode( {|| RandomInt( 1, Date() ) } ), 1102 )

RETURN

/* .T. when 1000 values of bValue are all whole numbers that pass bTest */
STATIC FUNCTION s_All( bValue, bTest )

   LOCAL lOk := .T.
   LOCAL nCount
   LOCAL xValue

   FOR nCount := 1 TO 1000
      xValue := Eval( bValue )
      IF !( ValType( xValue ) == "N" ) .OR. !( Int( xValue ) == xValue ) .OR. !Eval( bTest, xValue )
         lOk := .F.
      ENDIF
   NEXT

RETURN lOk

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
