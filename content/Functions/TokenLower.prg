/*
 * $DOC$
 * $NAME$
 * TokenLower()
 *
 * $ONELINER$
 * Change the first character of tokens to lower case
 *
 * $SYNTAX$
 * TokenLower( cString, [cDelimiter], [nTokenPos], [nSkipWidth] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change. Given with `@`, it also gets the result.
 *
 * `cDelimiter`: the characters that end a token. The default is the space,
 * the tab, the line end, the punctuation marks and `/\<>()^#&%+-*`.
 *
 * `nTokenPos`: how many tokens to change, from the first one. By default all
 * of them.
 *
 * `nSkipWidth`: how many delimiters in a row count as one. The default 0
 * means any number.
 *
 * $RETURNS$
 * The string with changed tokens.
 *
 * $DESCRIPTION$
 * TokenLower() changes only the first letter of each token. The other
 * letters stay as they are. Lower() changes all letters.
 *
 * $NOTES$
 * Polish letters are changed too.
 *
 * The delimiters can be left out: `TokenLower( cString, 1 )`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TokenLower( "good Morning" )      OK
 * TokenLower( "good Morning", , 5 ) OK
 * TokenLower( "/AB/AB/AB", "/", 2 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Lower(), Token(), TokenUpper()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'TokenLower( "good Morning" )      ', TokenLower( "good Morning" ), "good morning" )
   Check( 'TokenLower( "good Morning", , 5 ) ', TokenLower( "good Morning", , 5 ), "good morning" )
   Check( 'TokenLower( "/AB/AB/AB", "/", 2 ) ', TokenLower( "/AB/AB/AB", "/", 2 ), "/aB/aB/AB" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
