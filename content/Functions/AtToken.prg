/*
 * $DOC$
 * $NAME$
 * AtToken()
 *
 * $ONELINER$
 * Return the position of the n-th token in a string
 *
 * $SYNTAX$
 * AtToken( cString, [cDelimiter], [nCount] ) --> nPos
 *
 * $ARGUMENTS$
 * `cString`: the string to split.
 *
 * `cDelimiter`: the characters that end a token. The default is the space,
 * the tab, the line end, the punctuation marks and `/\<>()^#&%+-*`.
 *
 * `nCount`: which token to find. Without it the last one.
 *
 * $RETURNS$
 * The position where the token begins. 0 when there is no such token.
 *
 * $DESCRIPTION$
 * A token is a piece of text between delimiters, usually a word. AtToken()
 * gives its place and Token() its text. Without `nCount` the result is the
 * place of the last word.
 *
 * $NOTES$
 * Each character of `cDelimiter` is a delimiter. Only ASCII characters work.
 *
 * The delimiters can be left out: `AtToken( cString, 4 )`.
 *
 * The position counts characters, not bytes.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * AtToken( "Good Day" )                 OK
 * AtToken( "What a beautiful day.", 4 ) OK
 * AtToken( "What a beautiful day.", 6 ) OK
 * AtToken( "a,b,c", ",", 2 )            OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AtNum(), NumToken(), Token()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'AtToken( "Good Day" )                 ', AtToken( "Good Day" ), 6 )
   Check( 'AtToken( "What a beautiful day.", 4 ) ', AtToken( "What a beautiful day.", 4 ), 18 )
   Check( 'AtToken( "What a beautiful day.", 6 ) ', AtToken( "What a beautiful day.", 6 ), 0 )
   Check( 'AtToken( "a,b,c", ",", 2 )            ', AtToken( "a,b,c", ",", 2 ), 3 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
