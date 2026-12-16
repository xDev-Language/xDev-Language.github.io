/*
 * $DOC$
 * $NAME$
 * BRat()
 *
 * $ONELINER$
 * Return the position in bytes of the last occurrence of a substring
 *
 * $SYNTAX$
 * BRat( cSearch, cTarget, [nStart], [nEnd] ) --> nPosition
 *
 * $ARGUMENTS$
 * `cSearch`: the bytes to find.
 * `cTarget`: the string to search in.
 * `nStart`: the first byte position of the search. The default is 1.
 * `nEnd`: the last byte position of the search. The default is the end of
 * `cTarget`.
 *
 * $RETURNS$
 * The byte position of the last occurrence of `cSearch` in `cTarget`,
 * counted from the start of `cTarget`. 0 when it is not found.
 *
 * $DESCRIPTION$
 * BRat() works as RAt(), but the position counts bytes, not characters. It
 * searches from the end of `cTarget` towards the start and returns the first
 * match it finds there. Use it together with BSubStr(), BLeft() and BRight()
 * on binary data.
 *
 * The search covers only the bytes from `nStart` to `nEnd`, and `cSearch`
 * must lie whole inside them. `nStart` below 1 is the same as 1 and `nEnd`
 * after the end of the string is the same as the end. When `nStart` is
 * after `nEnd`, the result is 0. The fractional part of `nStart` and `nEnd`
 * is dropped.
 *
 * An empty `cSearch`, or one that is longer than the searched bytes, is
 * never found.
 *
 * $NOTES$
 * The comparison is exact, byte by byte, so upper and lower case differ.
 * BRat() can find bytes in the middle of a UTF-8 character, for example
 * BChr( 188 ), the second byte of "ż".
 *
 * `cSearch` or `cTarget` that is missing or not a string, and `nStart` or
 * `nEnd` that is not a number raise error 1102. This includes NIL passed as
 * `nStart`. To give `nEnd` only, pass 1 as `nStart`.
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
 * BAt(), BChr(), BLeft(), BLen(), BRight(), BSubStr(), RAt()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   // Whole string
   s_Check( 'Last of two', BRat( "Dev", "xDevDev" ), 5 )
   s_Check( 'Only one', BRat( "Dev", "xDev" ), 2 )
   s_Check( 'Case differs', BRat( "dev", "xDev" ), 0 )
   s_Check( 'Empty search', BRat( "", "xDev" ), 0 )
   s_Check( 'Search longer than target', BRat( "xDev", "Dev" ), 0 )
   s_Check( 'Empty target', BRat( "x", "" ), 0 )

   // Positions count bytes, "ż" takes two
   s_Check( 'Byte position after a UTF-8 character', BRat( "a", "żaba" ), 5 )
   s_Check( 'UTF-8 character', BRat( "ż", "żaba" ), 1 )
   s_Check( 'Second byte of a UTF-8 character', BRat( BChr( 188 ), "żaba" ), 2 )

   // Limits of the search
   s_Check( 'nEnd before the last match', BRat( "a", "żaba", 1, 4 ), 3 )
   s_Check( 'nStart', BRat( "a", "żaba", 4 ), 5 )
   s_Check( 'nStart after the end', BRat( "a", "żaba", 6 ), 0 )
   s_Check( 'nStart 0', BRat( "Dev", "xDev", 0 ), 2 )
   s_Check( 'Match not whole inside', BRat( "Dev", "xDev", 1, 3 ), 0 )
   s_Check( 'nEnd after the end', BRat( "ab", "abab", 2, 100 ), 3 )
   s_Check( 'Negative nEnd', BRat( "x", "xDev", 1, -1 ), 0 )
   s_Check( 'Fractional nEnd', BRat( "a", "żaba", 1, 4.9 ), 3 )

   // Wrong arguments
   s_Check( 'Expected error: missing target', s_ErrorCode( {|| BRat( "x" ) } ), 1102 )
   s_Check( 'Expected error: search is a number', s_ErrorCode( {|| BRat( 1, "x" ) } ), 1102 )
   s_Check( 'Expected error: nStart is a string', s_ErrorCode( {|| BRat( "x", "x", "1" ) } ), 1102 )
   s_Check( 'Expected error: nStart is NIL', s_ErrorCode( {|| BRat( "x", "x", NIL, 1 ) } ), 1102 )
   s_Check( 'Expected error: nEnd is a string', s_ErrorCode( {|| BRat( "x", "x", 1, "1" ) } ), 1102 )

RETURN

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
