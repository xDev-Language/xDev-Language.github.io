/*
 * $DOC$
 * $NAME$
 * RAt()
 *
 * $ONELINER$
 * Return the position of the last occurrence of a substring
 *
 * $SYNTAX$
 * RAt( cSearch, cTarget, [nStart], [nEnd] ) --> nPosition
 *
 * $ARGUMENTS$
 * `cSearch`: the text to search for.
 * `cTarget`: the string to search in.
 * `nStart`: the first character of `cTarget` to search, counted from 1.
 * Omitted or less than 1, the search starts at the first character.
 * `nEnd`: the last character of `cTarget` to search. Omitted or larger
 * than the length of `cTarget`, the search ends at the last character.
 *
 * $RETURNS$
 * The character position of the last occurrence of `cSearch` in `cTarget`,
 * counted from 1. 0 when `cSearch` is not found.
 *
 * $DESCRIPTION$
 * RAt() searches `cTarget` from the end towards the start. It counts
 * characters, not bytes. RAt( "a", "żaba" ) is 4, although "ż" takes two
 * bytes.
 *
 * With `nStart` and `nEnd` only the characters from `nStart` to `nEnd` are
 * searched. The whole occurrence must lie in this part. The returned
 * position still counts from the start of `cTarget`.
 *
 * The comparison is exact, letter case included. Occurrences can overlap,
 * so RAt( "aa", "aaa" ) is 2.
 *
 * $NOTES$
 * An empty `cSearch` gives 0. `nStart` larger than `nEnd` gives 0.
 *
 * `cSearch` or `cTarget` that is missing, not a string or not valid UTF-8
 * raises an argument error. So does `nStart` or `nEnd` that is given but not
 * a number.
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
 * At(), StrTran(), SubStr(), Right(), Len()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'RAt( "a", "żaba" )                    ', RAt( "a", "żaba" ), 4 )
   s_Check( 'RAt( "ż", "żaba" )                    ', RAt( "ż", "żaba" ), 1 )
   s_Check( 'RAt( "x", "żaba" )                    ', RAt( "x", "żaba" ), 0 )
   s_Check( 'RAt( "ab", "abcabc" )                 ', RAt( "ab", "abcabc" ), 4 )
   s_Check( 'RAt( "aa", "aaa" )                    ', RAt( "aa", "aaa" ), 2 )
   s_Check( 'RAt( "A", "żaba" )                    ', RAt( "A", "żaba" ), 0 )
   s_Check( 'RAt( "", "żaba" )                     ', RAt( "", "żaba" ), 0 )
   s_Check( 'RAt( "ab", "abcabc", 1, 4 )           ', RAt( "ab", "abcabc", 1, 4 ), 1 )
   s_Check( 'RAt( "ab", "abcabc", 1, 5 )           ', RAt( "ab", "abcabc", 1, 5 ), 4 )
   s_Check( 'RAt( "a", "żaba", 0, 100 )            ', RAt( "a", "żaba", 0, 100 ), 4 )
   s_Check( 'RAt( "a", "żaba", 3, 2 )              ', RAt( "a", "żaba", 3, 2 ), 0 )
   s_Check( 'RAt( 1, "a" ): expected error         ', s_Fails( {|| RAt( 1, "a" ) } ), .T. )
   s_Check( 'RAt( "a" ): expected error            ', s_Fails( {|| RAt( "a" ) } ), .T. )
   s_Check( 'RAt( "a", "a", "1" ): expected error  ', s_Fails( {|| RAt( "a", "a", "1" ) } ), .T. )

RETURN

STATIC FUNCTION s_Fails( bAction )

   LOCAL lFailed := .F.
   LOCAL bError := ErrorBlock( {| oError | Break( oError ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER
      lFailed := .T.
   ENDSEQUENCE
   ErrorBlock( bError )

RETURN lFailed

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
