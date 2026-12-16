/*
 * $DOC$
 * $NAME$
 * ATokens()
 *
 * $ONELINER$
 * Split a string into an array of tokens
 *
 * $SYNTAX$
 * ATokens( cString, [cDelimiter | lLines], [lSkipQuotes], [lDoubleQuotesOnly] ) --> aTokens
 *
 * $ARGUMENTS$
 * `cString`: the string to split.
 * `cDelimiter`: the string between the tokens. It may have more than one
 * byte, and it may be a UTF-8 character. The default is one space with the
 * special rules below.
 * `lLines`: .T. splits `cString` into lines instead.
 * `lSkipQuotes`: .T. ignores delimiters inside quotes. The default is .F.
 * `lDoubleQuotesOnly`: .T. makes `lSkipQuotes` use only double quotes. The
 * default is .F.
 *
 * $RETURNS$
 * An array of strings. It always has at least one element.
 *
 * $DESCRIPTION$
 * ATokens() cuts `cString` at each delimiter and returns the parts between
 * them. The delimiters themselves are not in the tokens.
 *
 * With a `cDelimiter` that is not empty, every delimiter counts. Two
 * delimiters next to each other give an empty token between them, a
 * delimiter at the start gives an empty first token, and a delimiter at the
 * end an empty last token. The whole `cDelimiter` must match, byte by byte,
 * so a delimiter such as "->" or "ż" works as one unit.
 *
 * Without `cDelimiter`, or with an empty string or .F. in its place, the
 * delimiter is one space and runs of spaces count as one delimiter. Spaces
 * at the start and at the end of `cString` are dropped first, so there are
 * no empty tokens. Only the space is a delimiter here, not a tab or a line
 * break.
 *
 * With .T. in place of `cDelimiter`, the delimiter is a line end: Chr( 13 ),
 * Chr( 10 ), or one of the pairs Chr( 13 ) + Chr( 10 ) and Chr( 10 ) +
 * Chr( 13 ). Two equal line ends in a row, such as Chr( 10 ) + Chr( 10 ),
 * give an empty line between them. A line end at the end of `cString` gives
 * an empty last line.
 *
 * With `lSkipQuotes` .T., a double quote or a single quote starts a quoted
 * part that ends at the next quote of the same kind. Delimiters inside it do
 * not split. The quotes stay in the token, and a quote counts anywhere in
 * the string, not only at the start of a token. A quote that is never
 * closed makes the rest of the string part of the last token. With
 * `lDoubleQuotesOnly` .T. as well, single quotes are plain characters.
 * `lDoubleQuotesOnly` without `lSkipQuotes` does nothing.
 *
 * An empty `cString`, or one with only spaces and the default delimiter,
 * gives an array with one empty string.
 *
 * $NOTES$
 * `cString` that is missing or not a string, a second argument that is not
 * a string, a logical value or NIL, and a third or fourth argument that is
 * not a logical value or NIL raise error 1102.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Token(), NumToken(), AtToken(), AtSkipStrings(), MemoLine(), Eol()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cCR := Chr( 13 )
   LOCAL cLF := Chr( 10 )

   // Default delimiter: spaces
   s_Check( 'Three words', s_Join( ATokens( "a b c" ) ), "[a][b][c]" )
   s_Check( 'Runs of spaces', s_Join( ATokens( "  a   b  " ) ), "[a][b]" )
   s_Check( 'Tab is no delimiter', s_Join( ATokens( "a" + Chr( 9 ) + "b" ) ), "[a" + Chr( 9 ) + "b]" )
   s_Check( 'Empty string', s_Join( ATokens( "" ) ), "[]" )
   s_Check( 'Empty string, one element', Len( ATokens( "" ) ), 1 )
   s_Check( 'Only spaces', s_Join( ATokens( "   " ) ), "[]" )
   s_Check( 'Empty delimiter', s_Join( ATokens( "a,b c", "" ) ), "[a,b][c]" )
   s_Check( '.F. as delimiter', s_Join( ATokens( " a  b", .F. ) ), "[a][b]" )

   // Given delimiter: every delimiter counts
   s_Check( 'Comma', s_Join( ATokens( "a,b,,c", "," ) ), "[a][b][][c]" )
   s_Check( 'Comma at both ends', s_Join( ATokens( ",a,", "," ) ), "[][a][]" )
   s_Check( 'Given space', s_Join( ATokens( "a  b", " " ) ), "[a][][b]" )
   s_Check( 'Two-byte delimiter', s_Join( ATokens( "a->b->c", "->" ) ), "[a][b][c]" )
   s_Check( 'UTF-8 delimiter', s_Join( ATokens( "ażbżc", "ż" ) ), "[a][b][c]" )
   s_Check( 'Delimiter not found', s_Join( ATokens( "abc", "," ) ), "[abc]" )

   // Lines
   s_Check( 'CR LF and LF', s_Join( ATokens( "a" + cCR + cLF + "b" + cLF + "c", .T. ) ), "[a][b][c]" )
   s_Check( 'LF CR', s_Join( ATokens( "a" + cLF + cCR + "b", .T. ) ), "[a][b]" )
   s_Check( 'Empty line', s_Join( ATokens( "a" + cLF + cLF + "b", .T. ) ), "[a][][b]" )
   s_Check( 'Line end at the end', s_Join( ATokens( "a" + cCR + cLF, .T. ) ), "[a][]" )
   s_Check( 'Spaces in lines', s_Join( ATokens( " a b " + cLF + "c", .T. ) ), "[ a b ][c]" )

   // Quotes
   s_Check( 'Quotes not skipped', s_Join( ATokens( 'a "b c" d' ) ), '[a]["b][c"][d]' )
   s_Check( 'Double quotes skipped', s_Join( ATokens( 'a "b c" d', , .T. ) ), '[a]["b c"][d]' )
   s_Check( 'Single quotes skipped', s_Join( ATokens( "a 'b c' d", , .T. ) ), "[a]['b c'][d]" )
   s_Check( 'Double quotes only', s_Join( ATokens( "a 'b c' d", , .T., .T. ) ), "[a]['b][c'][d]" )
   s_Check( 'Quote inside a token', s_Join( ATokens( 'x="1,2",y', ",", .T. ) ), '[x="1,2"][y]' )
   s_Check( 'Quote not closed', s_Join( ATokens( 'a "b c', , .T. ) ), '[a]["b c]' )
   s_Check( 'lDoubleQuotesOnly alone', s_Join( ATokens( 'a "b c"', , , .T. ) ), '[a]["b][c"]' )

   // Wrong arguments
   s_Check( 'Expected error: string is a number', s_ErrorCode( {|| ATokens( 1 ) } ), 1102 )
   s_Check( 'Expected error: no arguments', s_ErrorCode( {|| ATokens() } ), 1102 )
   s_Check( 'Expected error: delimiter is a number', s_ErrorCode( {|| ATokens( "a", 1 ) } ), 1102 )
   s_Check( 'Expected error: lSkipQuotes is a string', s_ErrorCode( {|| ATokens( "a", ",", "x" ) } ), 1102 )
   s_Check( 'Expected error: lDoubleQuotesOnly is a number', s_ErrorCode( {|| ATokens( "a", ",", .T., 1 ) } ), 1102 )

RETURN

// Join the tokens as "[token1][token2]..." to compare them as one string
STATIC FUNCTION s_Join( aTokens )

   LOCAL cResult := ""
   LOCAL nToken

   FOR nToken := 1 TO Len( aTokens )
      cResult += "[" + aTokens[ nToken ] + "]"
   NEXT

RETURN cResult

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
