/*
 * $DOC$
 * $NAME$
 * BSubStr()
 *
 * $ONELINER$
 * Return the bytes of a string from a byte position
 *
 * $SYNTAX$
 * BSubStr( cString, nStart, [nBytes] ) --> cSubstring
 *
 * $ARGUMENTS$
 * `cString`: the source string.
 * `nStart`: the position of the first byte, counted from 1. A negative
 * value counts from the end of the string, so -1 is the last byte.
 * `nBytes`: the number of bytes to return. Omitted, all bytes up to the
 * end of the string are returned.
 *
 * $RETURNS$
 * The selected bytes, or an empty string when `nStart` lies after the end
 * of the string.
 *
 * $DESCRIPTION$
 * BSubStr() works as SubStr(), but it counts bytes, not characters. Use it
 * for binary data and for fields of fixed size in bytes.
 *
 * `nStart` 0 is the same as 1. A negative `nStart` that reaches before the
 * start of the string also starts at byte 1. A negative `nBytes` gives an
 * empty string. When fewer bytes remain than `nBytes`, only these bytes are
 * returned.
 *
 * $NOTES$
 * BSubStr() can cut a UTF-8 character in the middle. The result then holds
 * only some of its bytes and is no valid text. StrIsUTF8() checks this.
 *
 * `cString` that is not a string, `nStart` that is not a number or
 * `nBytes` that is not a number raise an argument error.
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
 * BAsc(), BAt(), BChr(), BLeft(), BLen(), BRight(), BStuff(), SubStr(), StrIsUTF8()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'BSubStr( "xDev", 2 )            ', BSubStr( "xDev", 2 ), "Dev" )
   s_Check( 'BSubStr( "xDev", 2, 2 )         ', BSubStr( "xDev", 2, 2 ), "De" )
   s_Check( 'BSubStr( "xDev", -3 )           ', BSubStr( "xDev", -3 ), "Dev" )
   s_Check( 'BSubStr( "xDev", 0 )            ', BSubStr( "xDev", 0 ), "xDev" )
   s_Check( 'BSubStr( "xDev", 5 )            ', BSubStr( "xDev", 5 ), "" )
   s_Check( 'BSubStr( "xDev", 3, 10 )        ', BSubStr( "xDev", 3, 10 ), "ev" )
   s_Check( 'BSubStr( "xDev", 2, -1 )        ', BSubStr( "xDev", 2, -1 ), "" )
   s_Check( 'BSubStr( "żaba", 3 )            ', BSubStr( "żaba", 3 ), "aba" )
   s_Check( 'StrIsUTF8( BSubStr( "ż", 1, 1 ) )', StrIsUTF8( BSubStr( "ż", 1, 1 ) ), .F. )
   s_Check( 'BSubStr( 1, 1 ): expected error ', s_Fails( {|| BSubStr( 1, 1 ) } ), .T. )
   s_Check( 'BSubStr( "a" ): expected error  ', s_Fails( {|| BSubStr( "a" ) } ), .T. )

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
