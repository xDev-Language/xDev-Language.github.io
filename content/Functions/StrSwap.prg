/*
 * $DOC$
 * $NAME$
 * StrSwap()
 *
 * $ONELINER$
 * Exchange characters between two strings
 *
 * $SYNTAX$
 * StrSwap( [@]cString1, [@]cString2 ) --> cNull
 *
 * $ARGUMENTS$
 * `cString1`, `cString2`: the variables with the strings, given with `@`.
 *
 * $RETURNS$
 * An empty string. The results are in the two variables.
 *
 * $DESCRIPTION$
 * StrSwap() exchanges the characters of two strings. When one string is
 * longer, its remaining characters stay where they are, so both lengths stay
 * the same.
 *
 * $NOTES$
 * Without `@` the variable does not change.
 *
 * `cString1` or `cString2` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * StrSwap( @cStr1, @cStr2 ) OK
 * cStr1                     OK
 * cStr2                     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharMix(), CharSwap()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cStr1 := "1234567890"
   LOCAL cStr2 := "ABCDEFGHIJKLM"

   Check( 'StrSwap( @cStr1, @cStr2 ) ', StrSwap( @cStr1, @cStr2 ), "" )
   Check( 'cStr1                     ', cStr1, "ABCDEFGHIJ" )
   Check( 'cStr2                     ', cStr2, "1234567890KLM" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
