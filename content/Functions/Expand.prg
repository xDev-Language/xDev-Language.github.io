/*
 * $DOC$
 * $NAME$
 * Expand()
 *
 * $ONELINER$
 * Insert characters between all characters of a string
 *
 * $SYNTAX$
 * Expand( cString, [nCount], [xChar] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to spread.
 *
 * `nCount`: how many characters to put in each gap, 1 by default.
 *
 * `xChar`: the character to put in, as a string or a code. The default is a
 * space.
 *
 * $RETURNS$
 * The longer string.
 *
 * $DESCRIPTION$
 * Expand() puts characters between all characters of a string. `"TITLE"`
 * becomes `"T I T L E"`. Nothing is added after the last character.
 *
 * $NOTES$
 * `nCount` can be left out: `Expand( cString, "-" )`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Expand( "123456" )         OK
 * Expand( "123456", 2 )      OK
 * Expand( "123456", "." )    OK
 * Expand( "123456", 2, "." ) OK
 * Expand( "A" )              OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharMix(), CharSpread(), Replicate()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Expand( "123456" )         ', Expand( "123456" ), "1 2 3 4 5 6" )
   Check( 'Expand( "123456", 2 )      ', Expand( "123456", 2 ), "1  2  3  4  5  6" )
   Check( 'Expand( "123456", "." )    ', Expand( "123456", "." ), "1.2.3.4.5.6" )
   Check( 'Expand( "123456", 2, "." ) ', Expand( "123456", 2, "." ), "1..2..3..4..5..6" )
   Check( 'Expand( "A" )              ', Expand( "A" ), "A" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
