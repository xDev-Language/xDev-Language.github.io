/*
 * $DOC$
 * $NAME$
 * StrDiff()
 *
 * $ONELINER$
 * Calculate the similarity of two strings
 *
 * $SYNTAX$
 * StrDiff( cString1, cString2, [nReplace], [nDelete], [nInsert] ) --> nSimilarity
 *
 * $ARGUMENTS$
 * `cString1`: the string to change.
 *
 * `cString2`: the string to get.
 *
 * `nReplace`: the cost of replacing one character, 3 by default.
 *
 * `nDelete`: the cost of deleting one character, 6 by default.
 *
 * `nInsert`: the cost of inserting one character, 1 by default.
 *
 * $RETURNS$
 * The lowest cost of turning the first string into the second one. 0 when
 * they are the same.
 *
 * $DESCRIPTION$
 * StrDiff() tells how much two strings are alike. The smaller the number,
 * the closer they are. It helps to find a name written with a mistake: take
 * the name from the list with the lowest result.
 *
 * With all three costs set to 1 the result is the number of changes.
 *
 * $NOTES$
 * The order of the strings matters, because deleting costs more than
 * inserting.
 *
 * Upper and lower case letters are different.
 *
 * `cString1` or `cString2` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * StrDiff( "ABC", "ABC" )  OK
 * StrDiff( "ABC", "ADC" )  OK
 * StrDiff( "CBA", "ABC" )  OK
 * StrDiff( "ABC", "AXBC" ) OK
 * StrDiff( "AXBC", "ABC" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * PosDiff(), Soundex()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'StrDiff( "ABC", "ABC" )  ', StrDiff( "ABC", "ABC" ), 0 )
   Check( 'StrDiff( "ABC", "ADC" )  ', StrDiff( "ABC", "ADC" ), 3 )
   Check( 'StrDiff( "CBA", "ABC" )  ', StrDiff( "CBA", "ABC" ), 6 )
   Check( 'StrDiff( "ABC", "AXBC" ) ', StrDiff( "ABC", "AXBC" ), 1 )
   Check( 'StrDiff( "AXBC", "ABC" ) ', StrDiff( "AXBC", "ABC" ), 6 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
