/*
 * $DOC$
 * $NAME$
 * Word()
 *
 * $ONELINER$
 * Convert a number to an integer
 *
 * $SYNTAX$
 * Word( nNumber ) --> nInteger
 *
 * $ARGUMENTS$
 * `nNumber`: the number to convert.
 *
 * $RETURNS$
 * `nNumber` without its fractional part, as a 32-bit signed integer.
 *
 * $DESCRIPTION$
 * Word() drops the fractional part of `nNumber`, towards zero, so 3.7 gives
 * 3 and -3.7 gives -3. Older xBase programs used it to pass numbers to
 * external routines with the CALL command. xDev has no CALL command. It
 * keeps Word() so that programs that use it for other purposes still
 * compile.
 *
 * Despite its name, Word() does not limit the result to 16 bits or to
 * positive values. The result is a 32-bit signed integer, from -2147483648
 * to 2147483647. A value outside this range wraps around, so 2147483648
 * gives -2147483648. Use Int() for large numbers.
 *
 * $NOTES$
 * `nNumber` that is missing or not a number raises error 1102.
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
 * Int(), Round(), Val()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   // Whole numbers stay the same
   s_Check( 'Word( 5 )', Word( 5 ), 5 )
   s_Check( 'Word( 0 )', Word( 0 ), 0 )
   s_Check( 'Word( -5 )', Word( -5 ), -5 )

   // The fractional part is dropped towards zero
   s_Check( 'Word( 3.7 )', Word( 3.7 ), 3 )
   s_Check( 'Word( -3.7 )', Word( -3.7 ), -3 )
   s_Check( 'Word( 0.4 )', Word( 0.4 ), 0 )

   // No 16-bit limit
   s_Check( 'Word( 70000 )', Word( 70000 ), 70000 )
   s_Check( 'Word( -70000 )', Word( -70000 ), -70000 )

   // 32-bit limits
   s_Check( 'Word( 2147483647 )', Word( 2147483647 ), 2147483647 )
   s_Check( 'Word( -2147483648 )', Word( -2147483648 ), -2147483648 )
   s_Check( 'Word( 2147483648 ) wraps around', Word( 2147483648 ), -2147483648 )

   // Wrong arguments
   s_Check( 'Expected error: string', s_ErrorCode( {|| Word( "1" ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| Word( NIL ) } ), 1102 )
   s_Check( 'Expected error: no argument', s_ErrorCode( {|| Word() } ), 1102 )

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
