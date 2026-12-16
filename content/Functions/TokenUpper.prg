/*
 * $DOC$
 * $NAME$
 * TokenUpper()
 *
 * $ONELINER$
 * Change the first character of tokens to upper case
 *
 * $SYNTAX$
 * TokenUpper( cString, [cDelimiter], [nTokenPos], [nSkipWidth] ) --> cResult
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
 * TokenUpper() changes only the first letter of each token, which is how
 * names are written. The other letters stay as they are, so for a name in
 * upper case call Lower() first: `TokenUpper( Lower( cName ) )`.
 *
 * $NOTES$
 * Polish letters are changed too.
 *
 * The delimiters can be left out: `TokenUpper( cString, 1 )`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TokenUpper( "Good morning" )        OK
 * TokenUpper( "Good morning", , 5 )   OK
 * TokenUpper( "/ab/ab/ab", "/", 2 )   OK
 * TokenUpper( "anna maria kowalska" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Lower(), Token(), TokenLower(), Upper()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'TokenUpper( "Good morning" )        ', TokenUpper( "Good morning" ), "Good Morning" )
   Check( 'TokenUpper( "Good morning", , 5 )   ', TokenUpper( "Good morning", , 5 ), "Good Morning" )
   Check( 'TokenUpper( "/ab/ab/ab", "/", 2 )   ', TokenUpper( "/ab/ab/ab", "/", 2 ), "/Ab/Ab/ab" )
   Check( 'TokenUpper( "anna maria kowalska" ) ', TokenUpper( "anna maria kowalska" ), "Anna Maria Kowalska" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
