/*
 * $DOC$
 * $NAME$
 * CToBit()
 *
 * $ONELINER$
 * Convert a character string to an integer based on a bit pattern
 *
 * $SYNTAX$
 * CToBit( cString, cBitPattern ) --> nInteger
 *
 * $ARGUMENTS$
 * `cString`: the letters of the bits that are on, in any order.
 *
 * `cBitPattern`: one letter for each bit, at most 64. The last letter is
 * bit 0, the lowest one.
 *
 * $RETURNS$
 * The number with these bits on.
 *
 * $DESCRIPTION$
 * CToBit() turns a list of letters into a number, so many yes or no settings
 * fit in one value. With the pattern `"ADVSHR"` the letter `R` is 1, `H` is
 * 2, `S` is 4 and `A` is 32, so `"RA"` is 33.
 *
 * Letters that are not in the pattern are passed over.
 *
 * BitToC() is the reverse.
 *
 * $NOTES$
 * An argument that is not a string, or a pattern longer than 64 bytes,
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CToBit( "H", "ADVSHR" )                      OK
 * CToBit( "RA", "ADVSHR" )                     OK
 * CToBit( "XRYA", "ADVSHR" )                   OK
 * BitToC( CToBit( "RA", "ADVSHR" ), "ADVSHR" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BitToC(), CToN()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CToBit( "H", "ADVSHR" )                      ', CToBit( "H", "ADVSHR" ), 2 )
   Check( 'CToBit( "RA", "ADVSHR" )                     ', CToBit( "RA", "ADVSHR" ), 33 )
   Check( 'CToBit( "XRYA", "ADVSHR" )                   ', CToBit( "XRYA", "ADVSHR" ), 33 )
   Check( 'BitToC( CToBit( "RA", "ADVSHR" ), "ADVSHR" ) ', BitToC( CToBit( "RA", "ADVSHR" ), "ADVSHR" ), "AR" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
