/*
 * $DOC$
 * $NAME$
 * Random()
 *
 * $ONELINER$
 * Generate a random floating point number between two limits
 *
 * $SYNTAX$
 * Random() --> nRandom
 * Random( nMaxLimit ) --> nRandom
 * Random( nMinLimit, nMaxLimit ) --> nRandom
 *
 * $ARGUMENTS$
 * `nMinLimit`: the lower limit, 0 when only one argument is given.
 *
 * `nMaxLimit`: the upper limit, 1 when no argument is given.
 *
 * $RETURNS$
 * A random floating point number from `nMinLimit` up to, but not including,
 * `nMaxLimit`.
 *
 * $DESCRIPTION$
 * Random() takes a random value u with 0 <= u < 1 and returns
 * `nMinLimit` + ( `nMaxLimit` - `nMinLimit` ) * u. So:
 *
 * - Random() gives 0 <= n < 1.
 * - Random( 10 ) gives 0 <= n < 10.
 * - Random( 5, 10 ) gives 5 <= n < 10.
 * - Random( -1 ) gives -1 < n <= 0.
 * - Random( 10, 5 ) gives 5 < n <= 10. The limits are not swapped, so the
 *   first limit is the one that can be returned.
 * - Random( 5, 5 ) always gives 5.
 *
 * The result is always a floating point number, also for integer limits.
 * Use RandomInt() for whole numbers. The value u has 53 random bits, the
 * full precision of a floating point number.
 *
 * Random() and RandomInt() take their values from one shared SplitMix64
 * generator. The first call seeds it from the current time in nanoseconds,
 * so each run gives different numbers. RandomSeed( nSeed ) starts a
 * repeatable sequence.
 *
 * $NOTES$
 * NIL counts as an omitted argument: Random( NIL ) works as Random() and
 * Random( 10, NIL ) as Random( 10 ). With NIL as `nMinLimit` the lower limit
 * is 0. An argument of another type raises argument error 1102.
 *
 * The formula is computed in floating point. When `nMinLimit` is not 0, the
 * rounding of the last bit can, very rarely, give exactly `nMaxLimit`.
 *
 * The numbers are not suitable for passwords, keys or other security
 * purposes.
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
 * RandomInt(), RandomSeed(), Int(), Round()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nFirst

   s_Check( 'Random() is a number', ValType( Random() ), "N" )
   s_Check( 'Random() from 0 below 1', s_All( {|| Random() }, {| n | n >= 0 .AND. n < 1 } ), .T. )
   s_Check( 'Random( 10 ) from 0 below 10', s_All( {|| Random( 10 ) }, {| n | n >= 0 .AND. n < 10 } ), .T. )
   s_Check( 'Random( 2.5 ) from 0 below 2.5', s_All( {|| Random( 2.5 ) }, {| n | n >= 0 .AND. n < 2.5 } ), .T. )
   s_Check( 'Random( 5, 10 ) from 5 below 10', s_All( {|| Random( 5, 10 ) }, {| n | n >= 5 .AND. n < 10 } ), .T. )
   s_Check( 'Random( -1 ) above -1 up to 0', s_All( {|| Random( -1 ) }, {| n | n > -1 .AND. n <= 0 } ), .T. )
   s_Check( 'Random( 10, 5 ) above 5 up to 10', s_All( {|| Random( 10, 5 ) }, {| n | n > 5 .AND. n <= 10 } ), .T. )
   s_Check( 'Random( 5, 5 ) is 5', s_All( {|| Random( 5, 5 ) }, {| n | n == 5 } ), .T. )

   RandomSeed( 2026 )
   nFirst := Random()
   RandomSeed( 2026 )
   s_Check( 'Same seed, same number', Random(), nFirst )

   s_Check( 'Expected argument error: string', s_ErrorCode( {|| Random( "10" ) } ), 1102 )
   s_Check( 'Random( NIL ) from 0 below 1', s_All( {|| Random( NIL ) }, {| n | n >= 0 .AND. n < 1 } ), .T. )
   s_Check( 'Random( 10, NIL ) from 0 below 10', s_All( {|| Random( 10, NIL ) }, {| n | n >= 0 .AND. n < 10 } ), .T. )
   s_Check( 'Expected argument error: second', s_ErrorCode( {|| Random( 1, .T. ) } ), 1102 )

RETURN

/* .T. when 1000 values of bValue are all numbers that pass bTest */
STATIC FUNCTION s_All( bValue, bTest )

   LOCAL lOk := .T.
   LOCAL nCount
   LOCAL xValue

   FOR nCount := 1 TO 1000
      xValue := Eval( bValue )
      IF !( ValType( xValue ) == "N" ) .OR. !Eval( bTest, xValue )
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
