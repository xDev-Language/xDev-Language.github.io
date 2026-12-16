/*
 * $DOC$
 * $NAME$
 * CharOdd()
 *
 * $ONELINER$
 * Extract the characters at odd positions from a string
 *
 * $SYNTAX$
 * CharOdd( cString ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to read.
 *
 * $RETURNS$
 * The characters at the positions 1, 3, 5 and so on.
 *
 * $DESCRIPTION$
 * CharOdd() and CharEven() split a string made of pairs into its two halves.
 * CharMix() puts them together again.
 *
 * $NOTES$
 * The positions count characters, not bytes, so letters outside ASCII are
 * safe.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharOdd( "a1b2c3" ) OK
 * CharOdd( "x" )      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharEven(), CharMix()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharOdd( "a1b2c3" ) ', CharOdd( "a1b2c3" ), "abc" )
   Check( 'CharOdd( "x" )      ', CharOdd( "x" ), "x" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
