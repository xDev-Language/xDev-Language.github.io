/*
 * $DOC$
 * $NAME$
 * Right()
 *
 * $ONELINER$
 * Return the last characters of a string
 *
 * $SYNTAX$
 * Right( cString, nCount ) --> cSubString
 *
 * $ARGUMENTS$
 * `cString`: the source string.
 * `nCount`: the number of characters to return.
 *
 * $RETURNS$
 * The last `nCount` characters of `cString`.
 *
 * $DESCRIPTION$
 * Right() counts characters, not bytes, so it never cuts a UTF-8 character
 * in the middle. Right( "abż", 1 ) is "ż", which takes two bytes. BRight()
 * counts bytes.
 *
 * A negative or zero `nCount` gives an empty string. When `nCount` is
 * larger than the number of characters, the whole string is returned.
 *
 * $NOTES$
 * A combining mark is a character of its own, so Right() can return it
 * without the letter before it.
 *
 * `cString` that is not a string or `nCount` that is missing or not a
 * number raise an argument error.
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
 * Left(), SubStr(), Len(), Stuff(), BRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Right( "xDev", 3 )             ', Right( "xDev", 3 ), "Dev" )
   s_Check( 'Right( "abż", 1 )              ', Right( "abż", 1 ), "ż" )
   s_Check( 'Right( "żaba", 4 )             ', Right( "żaba", 4 ), "żaba" )
   s_Check( 'Right( "xDev", 10 )            ', Right( "xDev", 10 ), "xDev" )
   s_Check( 'Right( "xDev", 0 )             ', Right( "xDev", 0 ), "" )
   s_Check( 'Right( "xDev", -1 )            ', Right( "xDev", -1 ), "" )
   s_Check( 'Right( "x" ): expected error   ', s_Fails( {|| Right( "x" ) } ), .T. )
   s_Check( 'Right( 1, 1 ): expected error  ', s_Fails( {|| Right( 1, 1 ) } ), .T. )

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
