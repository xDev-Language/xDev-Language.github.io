/*
 * $DOC$
 * $NAME$
 * SubStr()
 *
 * $ONELINER$
 * Return a part of a string
 *
 * $SYNTAX$
 * SubStr( cString, nStart, [nCount] ) --> cSubstring
 *
 * $ARGUMENTS$
 * `cString`: the source string.
 * `nStart`: the position of the first character, counted from 1. A
 * negative value counts from the end of the string, so -1 is the last
 * character.
 * `nCount`: the number of characters to return. Omitted, all characters up
 * to the end of the string are returned.
 *
 * $RETURNS$
 * The selected characters, or an empty string when `nStart` lies after the
 * end of the string.
 *
 * $DESCRIPTION$
 * SubStr() counts characters, not bytes, so it never cuts a UTF-8
 * character in the middle. SubStr( "żaba", 1, 1 ) is "ż", which takes two
 * bytes. BSubStr() counts bytes.
 *
 * `nStart` 0 is the same as 1. A negative `nStart` that reaches before the
 * start of the string also starts at the first character. A negative
 * `nCount` gives an empty string. When fewer characters remain than
 * `nCount`, only these characters are returned.
 *
 * $NOTES$
 * A combining mark is a character of its own, so SubStr() can separate it
 * from the letter before it.
 *
 * `cString` that is not a string, `nStart` that is missing or not a number
 * or `nCount` that is not a number raise an argument error.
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
 * Left(), Right(), Len(), Stuff(), BSubStr()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'SubStr( "żaba", 2 )              ', SubStr( "żaba", 2 ), "aba" )
   s_Check( 'SubStr( "żaba", 1, 1 )           ', SubStr( "żaba", 1, 1 ), "ż" )
   s_Check( 'SubStr( "żaba", -2 )             ', SubStr( "żaba", -2 ), "ba" )
   s_Check( 'SubStr( "żaba", 0 )              ', SubStr( "żaba", 0 ), "żaba" )
   s_Check( 'SubStr( "żaba", 5 )              ', SubStr( "żaba", 5 ), "" )
   s_Check( 'SubStr( "żaba", 3, 10 )          ', SubStr( "żaba", 3, 10 ), "ba" )
   s_Check( 'SubStr( "żaba", 2, -1 )          ', SubStr( "żaba", 2, -1 ), "" )
   s_Check( 'SubStr( 1, 1 ): expected error   ', s_Fails( {|| SubStr( 1, 1 ) } ), .T. )
   s_Check( 'SubStr( "a" ): expected error    ', s_Fails( {|| SubStr( "a" ) } ), .T. )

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
