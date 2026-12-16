/*
 * $DOC$
 * $NAME$
 * StrTran()
 *
 * $ONELINER$
 * Search and replace text in a string
 *
 * $SYNTAX$
 * StrTran( cString, cSearch, [cReplace], [nStart], [nCount] ) --> cNewString
 *
 * $ARGUMENTS$
 * `cString`: the string to search in.
 * `cSearch`: the text to search for.
 * `cReplace`: the text to put in place of `cSearch`. Omitted, each found
 * `cSearch` is removed.
 * `nStart`: the number of the first occurrence to replace. The earlier
 * occurrences stay. Omitted, it is 1.
 * `nCount`: the number of occurrences to replace. Omitted or negative, all
 * occurrences from `nStart` on are replaced.
 *
 * $RETURNS$
 * A copy of `cString` with the occurrences of `cSearch` replaced.
 *
 * $DESCRIPTION$
 * StrTran() searches `cString` from left to right. After an occurrence is
 * found, the search goes on behind it, so occurrences do not overlap.
 * StrTran( "aaa", "aa", "b" ) is "ba".
 *
 * `nStart` and `nCount` count occurrences, not characters.
 * StrTran( "a.b.c.d", ".", "-", 2, 1 ) replaces only the second dot.
 *
 * The comparison is exact, letter case included. `cSearch` and `cReplace`
 * can have a different length, and they can hold any UTF-8 characters.
 *
 * $NOTES$
 * An empty `cSearch` or a negative `nStart` returns `cString` unchanged.
 *
 * `nStart` 0 or `nCount` 0 returns an empty string.
 *
 * `cString` or `cSearch` that is missing or not a string raises an
 * argument error. So does `cReplace` that is given but not a string, or
 * `nStart` or `nCount` that is given but not a number.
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
 * At(), RAt(), SubStr(), AllTrim()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'StrTran( "a-b-c", "-", "+" )            ', StrTran( "a-b-c", "-", "+" ), "a+b+c" )
   s_Check( 'StrTran( "a-b-c", "-" )                 ', StrTran( "a-b-c", "-" ), "abc" )
   s_Check( 'StrTran( "żaba", "a", "ą" )             ', StrTran( "żaba", "a", "ą" ), "żąbą" )
   s_Check( 'StrTran( "żaba", "ż", "zh" )            ', StrTran( "żaba", "ż", "zh" ), "zhaba" )
   s_Check( 'StrTran( "aaa", "aa", "b" )             ', StrTran( "aaa", "aa", "b" ), "ba" )
   s_Check( 'StrTran( "Abc abc", "a", "x" )          ', StrTran( "Abc abc", "a", "x" ), "Abc xbc" )
   s_Check( 'StrTran( "a.b.c.d", ".", "-", 2 )       ', StrTran( "a.b.c.d", ".", "-", 2 ), "a.b-c-d" )
   s_Check( 'StrTran( "a.b.c.d", ".", "-", 2, 1 )    ', StrTran( "a.b.c.d", ".", "-", 2, 1 ), "a.b-c.d" )
   s_Check( 'StrTran( "a.b.c.d", ".", "-", 1, -1 )   ', StrTran( "a.b.c.d", ".", "-", 1, -1 ), "a-b-c-d" )
   s_Check( 'StrTran( "a.b", ".", "-", 0 )           ', StrTran( "a.b", ".", "-", 0 ), "" )
   s_Check( 'StrTran( "a.b", ".", "-", -1 )          ', StrTran( "a.b", ".", "-", -1 ), "a.b" )
   s_Check( 'StrTran( "a.b", "", "-" )               ', StrTran( "a.b", "", "-" ), "a.b" )
   s_Check( 'StrTran( 1, "a" ): expected error       ', s_Fails( {|| StrTran( 1, "a" ) } ), .T. )
   s_Check( 'StrTran( "a" ): expected error          ', s_Fails( {|| StrTran( "a" ) } ), .T. )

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
