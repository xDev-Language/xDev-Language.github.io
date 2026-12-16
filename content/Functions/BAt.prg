/*
 * $DOC$
 * $NAME$
 * BAt()
 *
 * $ONELINER$
 * Return the position in bytes of a substring within a string
 *
 * $SYNTAX$
 * BAt( cSearch, cTarget, [nStart], [nEnd] ) --> nPosition
 *
 * $ARGUMENTS$
 * `cSearch`: the bytes to find.
 * `cTarget`: the string to search in.
 * `nStart`: the byte position where the search starts. The default is 1.
 * `nEnd`: the last byte position of the search. The default is the end of
 * `cTarget`.
 *
 * $RETURNS$
 * The byte position of the first occurrence of `cSearch` in `cTarget`,
 * counted from the start of `cTarget`. 0 when it is not found.
 *
 * $DESCRIPTION$
 * BAt() works as At(), but the position counts bytes, not characters. Use
 * it together with BSubStr(), BLeft() and BRight() on binary data.
 *
 * The search covers only the bytes from `nStart` to `nEnd`, and `cSearch`
 * must lie whole inside them. `nStart` below 1 is the same as 1 and `nEnd`
 * after the end of the string is the same as the end. When `nStart` is
 * after `nEnd`, the result is 0. An empty `cSearch` is never found.
 *
 * $NOTES$
 * The comparison is exact, byte by byte, so upper and lower case differ.
 *
 * `cSearch` or `cTarget` that is missing or not a string, and `nStart` or
 * `nEnd` that is not a number raise an argument error.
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
 * BAsc(), BChr(), BLeft(), BLen(), BRight(), BStuff(), BSubStr(), At()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'BAt( "Dev", "xDev" )               ', BAt( "Dev", "xDev" ), 2 )
   s_Check( 'BAt( "dev", "xDev" )               ', BAt( "dev", "xDev" ), 0 )
   s_Check( 'BAt( "", "xDev" )                  ', BAt( "", "xDev" ), 0 )
   s_Check( 'BAt( "a", "żaba" )                 ', BAt( "a", "żaba" ), 3 )
   s_Check( 'BAt( "a", "żaba", 4 )              ', BAt( "a", "żaba", 4 ), 5 )
   s_Check( 'BAt( "a", "żaba", 4, 4 )           ', BAt( "a", "żaba", 4, 4 ), 0 )
   s_Check( 'BAt( "Dev", "xDev", 0 )            ', BAt( "Dev", "xDev", 0 ), 2 )
   s_Check( 'BAt( "Dev", "xDev", 1, 3 )         ', BAt( "Dev", "xDev", 1, 3 ), 0 )
   s_Check( 'BAt( "x", "xDev", 5 )              ', BAt( "x", "xDev", 5 ), 0 )
   s_Check( 'BAt( "x" ): expected error         ', s_Fails( {|| BAt( "x" ) } ), .T. )
   s_Check( 'BAt( 1, "x" ): expected error      ', s_Fails( {|| BAt( 1, "x" ) } ), .T. )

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
