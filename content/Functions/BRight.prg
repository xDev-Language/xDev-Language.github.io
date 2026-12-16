/*
 * $DOC$
 * $NAME$
 * BRight()
 *
 * $ONELINER$
 * Return the last bytes of a string
 *
 * $SYNTAX$
 * BRight( cString, nBytes ) --> cSubString
 *
 * $ARGUMENTS$
 * `cString`: the source string.
 * `nBytes`: the number of bytes to return.
 *
 * $RETURNS$
 * The last `nBytes` bytes of `cString`.
 *
 * $DESCRIPTION$
 * BRight() works as Right(), but it counts bytes, not characters. Use it for
 * binary data and for fields of fixed size in bytes.
 *
 * A negative or zero `nBytes` gives an empty string. When `nBytes` is larger
 * than the string, the whole string is returned.
 *
 * $NOTES$
 * BRight() can cut a UTF-8 character in the middle. The result then holds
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
 * BAsc(), BAt(), BChr(), BLeft(), BLen(), BStuff(), BSubStr(), Right()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'BRight( "xDev", 3 )                ', BRight( "xDev", 3 ), "Dev" )
   s_Check( 'BRight( "xDev", 10 )               ', BRight( "xDev", 10 ), "xDev" )
   s_Check( 'BRight( "xDev", 0 )                ', BRight( "xDev", 0 ), "" )
   s_Check( 'BRight( "xDev", -1 )               ', BRight( "xDev", -1 ), "" )
   s_Check( 'BRight( "abż", 2 )                 ', BRight( "abż", 2 ), "ż" )
   s_Check( 'StrIsUTF8( BRight( "abż", 1 ) )    ', StrIsUTF8( BRight( "abż", 1 ) ), .F. )
   s_Check( 'BRight( "x" ): expected error      ', s_Fails( {|| BRight( "x" ) } ), .T. )
   s_Check( 'BRight( 1, 1 ): expected error     ', s_Fails( {|| BRight( 1, 1 ) } ), .T. )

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
