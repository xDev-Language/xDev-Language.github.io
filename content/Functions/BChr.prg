/*
 * $DOC$
 * $NAME$
 * BChr()
 *
 * $ONELINER$
 * Return a one-byte string from a byte value
 *
 * $SYNTAX$
 * BChr( nByte ) --> cByte
 *
 * $ARGUMENTS$
 * `nByte`: the value of the byte, from 0 to 255.
 *
 * $RETURNS$
 * A string of exactly one byte.
 *
 * $DESCRIPTION$
 * BChr() makes one byte of any value. Use it for binary data: file
 * headers, checksums, masks and other bytes that are not text.
 *
 * Chr() makes a character from its Unicode code and writes it in UTF-8, so
 * from the code 128 up it takes two to four bytes. BChr( 255 ) is one byte,
 * while Chr( 255 ) is the character "ÿ" in two bytes.
 *
 * BAsc() does the reverse and returns the value of the first byte.
 *
 * $NOTES$
 * Only the low 8 bits of `nByte` are used, so BChr( 256 ) gives the byte 0
 * and BChr( -1 ) the byte 255.
 *
 * A byte from 128 up is not a UTF-8 character on its own. Text functions
 * that count characters can see it as an invalid character. Use the byte
 * functions BLen(), BSubStr(), BLeft(), BRight() and BAt() for such data.
 *
 * `nByte` that is missing or not a number raises an argument error.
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
 * BAsc(), BAt(), BLeft(), BLen(), BRight(), BStuff(), BSubStr(), Chr(), StrIsUTF8()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'BChr( 65 )                 ', BChr( 65 ), "A" )
   s_Check( 'BLen( BChr( 255 ) )        ', BLen( BChr( 255 ) ), 1 )
   s_Check( 'BLen( Chr( 255 ) )         ', BLen( Chr( 255 ) ), 2 )
   s_Check( 'BAsc( BChr( 255 ) )        ', BAsc( BChr( 255 ) ), 255 )
   s_Check( 'BAsc( BChr( 256 ) )        ', BAsc( BChr( 256 ) ), 0 )
   s_Check( 'BAsc( BChr( -1 ) )         ', BAsc( BChr( -1 ) ), 255 )
   s_Check( 'StrIsUTF8( BChr( 255 ) )   ', StrIsUTF8( BChr( 255 ) ), .F. )
   s_Check( 'All bytes 0..255           ', s_AllBytes(), .T. )
   s_Check( 'BChr( "A" ): expected error', s_Fails( {|| BChr( "A" ) } ), .T. )
   s_Check( 'BChr(): expected error     ', s_Fails( {|| BChr() } ), .T. )

RETURN

STATIC FUNCTION s_AllBytes()

   LOCAL n

   FOR n := 0 TO 255
      IF BLen( BChr( n ) ) != 1 .OR. BAsc( BChr( n ) ) != n
         RETURN .F.
      ENDIF
   NEXT

RETURN .T.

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
