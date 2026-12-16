/*
 * $DOC$
 * $NAME$
 * CharEven()
 *
 * $ONELINER$
 * Extract the characters at even positions from a string
 *
 * $SYNTAX$
 * CharEven( cString ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to read.
 *
 * $RETURNS$
 * The characters at the positions 2, 4, 6 and so on.
 *
 * $DESCRIPTION$
 * CharEven() and CharOdd() split a string made of pairs into its two halves.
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
 * CharEven( "a1b2c3" ) OK
 * CharEven( "x" )      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharMix(), CharOdd()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharEven( "a1b2c3" ) ', CharEven( "a1b2c3" ), "123" )
   Check( 'CharEven( "x" )      ', CharEven( "x" ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
