/*
 * $DOC$
 * $NAME$
 * BLeft()
 *
 * $ONELINER$
 * Return the first bytes of a string
 *
 * $SYNTAX$
 * BLeft( cString, nBytes ) --> cSubString
 *
 * $ARGUMENTS$
 * `cString`: the source string.
 * `nBytes`: the number of bytes to return.
 *
 * $RETURNS$
 * The first `nBytes` bytes of `cString`.
 *
 * $DESCRIPTION$
 * BLeft() works as Left(), but it counts bytes, not characters. Use it for
 * binary data and for fields of fixed size in bytes.
 *
 * A negative or zero `nBytes` gives an empty string. When `nBytes` is larger
 * than the string, the whole string is returned.
 *
 * $NOTES$
 * BLeft() can cut a UTF-8 character in the middle. The result then holds
 * only some of its bytes and is no valid text. StrIsUTF8() checks this.
 *
 * `cString` that is not a string or `nBytes` that is missing or not a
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
 * BAsc(), BAt(), BChr(), BLen(), BRight(), BStuff(), BSubStr(), Left()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'BLeft( "xDev", 2 )                 ', BLeft( "xDev", 2 ), "xD" )
   s_Check( 'BLeft( "xDev", 10 )                ', BLeft( "xDev", 10 ), "xDev" )
   s_Check( 'BLeft( "xDev", 0 )                 ', BLeft( "xDev", 0 ), "" )
   s_Check( 'BLeft( "xDev", -1 )                ', BLeft( "xDev", -1 ), "" )
   s_Check( 'BLeft( "żaba", 2 )                 ', BLeft( "żaba", 2 ), "ż" )
   s_Check( 'StrIsUTF8( BLeft( "żaba", 1 ) )    ', StrIsUTF8( BLeft( "żaba", 1 ) ), .F. )
   s_Check( 'BLeft( "x" ): expected error       ', s_Fails( {|| BLeft( "x" ) } ), .T. )
   s_Check( 'BLeft( 1, 1 ): expected error      ', s_Fails( {|| BLeft( 1, 1 ) } ), .T. )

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
