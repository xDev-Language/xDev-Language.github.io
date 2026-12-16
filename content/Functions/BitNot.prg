/*
 * $DOC$
 * $NAME$
 * BitNot()
 *
 * $ONELINER$
 * Invert all bits of an integer
 *
 * $SYNTAX$
 * BitNot( nInteger ) --> nResult
 *
 * $ARGUMENTS$
 * `nInteger`: the number.
 *
 * $RETURNS$
 * A signed 64-bit integer with every bit of `nInteger` inverted.
 *
 * $DESCRIPTION$
 * All 64 bits are inverted, also the sign bit. For this reason the result
 * of a positive number is negative, and BitNot( n ) is -n - 1 for
 * every whole number. BitNot( 0 ) is -1, BitNot( -1 ) is 0.
 *
 * BitNot() is mostly used to build a mask for BitAnd():
 * BitAnd( n, BitNot( 7 ) ) resets the three lowest bits of n.
 *
 * The decimals of the number are cut off toward zero, with no error.
 * BitNot( 5.5 ) works with 5. Further arguments are ignored and not checked.
 *
 * $NOTES$
 * A missing argument, an argument that is not a number, or a number outside
 * the signed 64-bit range raises argument error 1102.
 *
 * NumNot() also accepts a string of hex digits and gives -1 instead of
 * raising an error.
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
 * BitAnd(), BitOr(), BitXor(), NumNot()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Zero', BitNot( 0 ), -1 )
   s_Check( 'Minus one', BitNot( -1 ), 0 )
   s_Check( 'Positive number', BitNot( 5 ), -6 )
   s_Check( 'Negative number', BitNot( -6 ), 5 )
   s_Check( 'Twice gives the number back', BitNot( BitNot( 1234 ) ), 1234 )
   s_Check( 'Mask for BitAnd()', BitAnd( 255, BitNot( 7 ) ), 248 )
   s_Check( 'Largest number', BitNot( 9223372036854775807 ), BitSet( 0, 63 ) )
   s_Check( 'Whole number with decimals', BitNot( 5.0 ), -6 )
   s_Check( 'Second argument ignored', BitNot( 5, 1 ), -6 )

   // The decimals are cut off toward zero
   s_Check( 'Decimals cut off', BitNot( 5.5 ), -6 )
   s_Check( 'Cut toward zero', BitNot( -6.9 ), 5 )

   s_Check( 'Expected argument error: too large', s_ErrorCode( {|| BitNot( 1e30 ) } ), 1102 )
   s_Check( 'Expected argument error: string', s_ErrorCode( {|| BitNot( "5" ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| BitNot( NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing argument', s_ErrorCode( {|| BitNot() } ), 1102 )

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
