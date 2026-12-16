/*
 * $DOC$
 * $NAME$
 * Left()
 *
 * $ONELINER$
 * Return the first characters of a string
 *
 * $SYNTAX$
 * Left( cString, nCount ) --> cSubString
 *
 * $ARGUMENTS$
 * `cString`: the source string.
 * `nCount`: the number of characters to return.
 *
 * $RETURNS$
 * The first `nCount` characters of `cString`.
 *
 * $DESCRIPTION$
 * Left() counts characters, not bytes, so it never cuts a UTF-8 character
 * in the middle. Left( "żaba", 1 ) is "ż", which takes two bytes. BLeft()
 * counts bytes.
 *
 * A negative or zero `nCount` gives an empty string. When `nCount` is
 * larger than the number of characters, the whole string is returned.
 *
 * $NOTES$
 * A combining mark is a character of its own, so Left() can separate it
 * from the letter before it.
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
 * Right(), SubStr(), Len(), Stuff(), BLeft()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Left( "xDev", 2 )              ', Left( "xDev", 2 ), "xD" )
   s_Check( 'Left( "żaba", 1 )              ', Left( "żaba", 1 ), "ż" )
   s_Check( 'Left( "żaba", 3 )              ', Left( "żaba", 3 ), "żab" )
   s_Check( 'Left( "xDev", 10 )             ', Left( "xDev", 10 ), "xDev" )
   s_Check( 'Left( "xDev", 0 )              ', Left( "xDev", 0 ), "" )
   s_Check( 'Left( "xDev", -1 )             ', Left( "xDev", -1 ), "" )
   s_Check( 'Left( "x" ): expected error    ', s_Fails( {|| Left( "x" ) } ), .T. )
   s_Check( 'Left( 1, 1 ): expected error   ', s_Fails( {|| Left( 1, 1 ) } ), .T. )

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
