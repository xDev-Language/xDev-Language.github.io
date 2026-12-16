/*
 * $DOC$
 * $NAME$
 * CharSpread()
 *
 * $ONELINER$
 * Format a character string for block paragraphs
 *
 * $SYNTAX$
 * CharSpread( cString, nLineLen, [xInsChar] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the line of text.
 *
 * `nLineLen`: the new length of the line in characters.
 *
 * `xInsChar`: the character between the words, as a string or a code. The
 * default is a space.
 *
 * $RETURNS$
 * The line made as long as `nLineLen`.
 *
 * $DESCRIPTION$
 * CharSpread() makes the gaps between the words wider until the line is full.
 * With each line of a paragraph done this way both edges of the text are
 * straight. The extra characters are shared out from both ends of the line.
 *
 * $NOTES$
 * A line without a gap, or one that is already long enough, does not change.
 *
 * Use AllTrim() first. Spaces at the beginning and at the end count in the
 * length and do not grow.
 *
 * `cString` that is not a string, or `nLineLen` that is not a number, raises
 * an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharSpread( "123456", 20, "." )          OK
 * CharSpread( "1.2.3.4.5.6", 20, 46 )      OK
 * CharSpread( "11.22........33", 20, "." ) OK
 * CharSpread( "Ala ma kota", 15 )          OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AllTrim(), Expand(), MemoLine()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharSpread( "123456", 20, "." )          ', CharSpread( "123456", 20, "." ), "123456" )
   Check( 'CharSpread( "1.2.3.4.5.6", 20, 46 )      ', CharSpread( "1.2.3.4.5.6", 20, 46 ), "1...2...3..4...5...6" )
   Check( 'CharSpread( "11.22........33", 20, "." ) ', CharSpread( "11.22........33", 20, "." ), "11....22..........33" )
   Check( 'CharSpread( "Ala ma kota", 15 )          ', CharSpread( "Ala ma kota", 15 ), "Ala   ma   kota" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
