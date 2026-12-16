/*
 * $DOC$
 * $NAME$
 * CharHist()
 *
 * $ONELINER$
 * Create a histogram of the characters in a string
 *
 * $SYNTAX$
 * CharHist( [cString] ) --> aHistogram
 *
 * $ARGUMENTS$
 * `cString`: the string to count. Without it all the counts are 0.
 *
 * $RETURNS$
 * An array of 256 numbers.
 *
 * $DESCRIPTION$
 * CharHist() counts how often each character occurs. The character with the
 * code `n` is in the element `n + 1`, because an array begins at 1 and the
 * codes at 0: `aHist[ Asc( "e" ) + 1 ]`.
 *
 * Upper and lower case letters are counted apart. Use Lower() first to count
 * them together.
 *
 * $NOTES$
 * Characters with a code above 255 are not counted.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * aHist[ Asc( "e" ) + 1 ] OK
 * aHist[ Asc( "l" ) + 1 ] OK
 * aHist[ Asc( "z" ) + 1 ] OK
 * Len( CharHist() )       OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Asc(), CharList(), NumAt()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aHist := CharHist( "The excellent xDev compiler" )

   Check( 'aHist[ Asc( "e" ) + 1 ] ', aHist[ Asc( "e" ) + 1 ], 6 )
   Check( 'aHist[ Asc( "l" ) + 1 ] ', aHist[ Asc( "l" ) + 1 ], 3 )
   Check( 'aHist[ Asc( "z" ) + 1 ] ', aHist[ Asc( "z" ) + 1 ], 0 )
   Check( 'Len( CharHist() )       ', Len( CharHist() ), 256 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
