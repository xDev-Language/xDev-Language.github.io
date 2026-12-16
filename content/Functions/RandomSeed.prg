/*
 * $DOC$
 * $NAME$
 * RandomSeed()
 *
 * $ONELINER$
 * Set the seed of the random number generator
 *
 * $SYNTAX$
 * RandomSeed( [nSeed] ) --> NIL
 *
 * $ARGUMENTS$
 * `nSeed`: the new seed, any integer. Without it the generator is seeded
 * from the current time.
 *
 * $RETURNS$
 * NIL. The previous seed is not returned.
 *
 * $DESCRIPTION$
 * Random() and RandomInt() take their values from one shared SplitMix64
 * generator. RandomSeed( `nSeed` ) puts the generator into a fixed state, so
 * the calls that follow give the same sequence of numbers every time the
 * program runs. This is useful for tests and for simulations that must be
 * repeated.
 *
 * The sequence is shared: after the same seed, the same calls of Random()
 * and RandomInt() in the same order give the same values. A call of either
 * function moves the sequence one step forward.
 *
 * The seed is taken as a 64-bit integer. A seed with decimals is cut
 * towards zero first, so RandomSeed( 42.7 ) is the same as
 * RandomSeed( 42 ). Zero and negative seeds are valid.
 *
 * RandomSeed() without an argument seeds the generator from the current
 * time in nanoseconds. A program that never calls RandomSeed() gets the
 * same treatment at its first call of Random() or RandomInt(), so each run
 * gives different numbers.
 *
 * $NOTES$
 * `nSeed` that is passed must be a number. Any other type raises argument
 * error 1102, and so does NIL, so RandomSeed( NIL ) is an error. Use
 * RandomSeed() without arguments for a seed from the clock.
 *
 * The example compares only values produced after the same seed. It
 * catches deliberate argument errors and verifies their error codes. A
 * missing or different error fails the check.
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
 * Random(), RandomInt(), Seconds()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nFirst
   LOCAL nSecond
   LOCAL nInteger

   s_Check( 'Returns NIL', RandomSeed( 1 ), NIL )
   s_Check( 'Returns NIL without seed', RandomSeed(), NIL )

   RandomSeed( 2026 )
   nFirst := Random()
   nSecond := Random()
   nInteger := RandomInt( 1000000 )

   RandomSeed( 2026 )
   s_Check( 'Same seed, same first number', Random(), nFirst )
   s_Check( 'Same seed, same second number', Random(), nSecond )
   s_Check( 'Same seed, same integer', RandomInt( 1000000 ), nInteger )

   RandomSeed( 2026 )
   RandomInt( 10 )
   s_Check( 'One shared sequence', Random(), nSecond )

   RandomSeed( 2026.9 )
   s_Check( 'Decimals are cut', Random(), nFirst )

   RandomSeed( -1 )
   nFirst := Random()
   RandomSeed( -1 )
   s_Check( 'Negative seed', Random(), nFirst )

   s_Check( 'Expected argument error: string', s_ErrorCode( {|| RandomSeed( "42" ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| RandomSeed( NIL ) } ), 1102 )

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
