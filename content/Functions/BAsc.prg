/*
 * $DOC$
 * $NAME$
 * BAsc()
 *
 * $ONELINER$
 * Return the value of the first byte of a string
 *
 * $SYNTAX$
 * BAsc( cString ) --> nByte
 *
 * $ARGUMENTS$
 * `cString`: the string whose first byte is read.
 *
 * $RETURNS$
 * The value of the first byte, from 0 to 255. 0 for an empty string.
 *
 * $DESCRIPTION$
 * BAsc() reads one byte of binary data. BChr() does the reverse.
 *
 * Asc() returns the Unicode code of the first character, which in UTF-8
 * can take two to four bytes. BAsc() returns only the first of these bytes:
 * BAsc( "ÿ" ) is 195, while Asc( "ÿ" ) is 255.
 *
 * $NOTES$
 * To read a byte in the middle of a string use BAsc( BSubStr( cString,
 * nPos ) ).
 *
 * `cString` that is missing or not a string raises an argument error.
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
 * BAt(), BChr(), BLeft(), BLen(), BRight(), BStuff(), BSubStr(), Asc()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'BAsc( "A" )                 ', BAsc( "A" ), 65 )
   s_Check( 'BAsc( "" )                  ', BAsc( "" ), 0 )
   s_Check( 'BAsc( BChr( 255 ) )         ', BAsc( BChr( 255 ) ), 255 )
   s_Check( 'BAsc( "ÿ" )                 ', BAsc( "ÿ" ), 195 )
   s_Check( 'Asc( "ÿ" )                  ', Asc( "ÿ" ), 255 )
   s_Check( 'BAsc( BSubStr( "ÿ", 2 ) )   ', BAsc( BSubStr( "ÿ", 2 ) ), 191 )
   s_Check( 'BAsc( 65 ): expected error  ', s_Fails( {|| BAsc( 65 ) } ), .T. )
   s_Check( 'BAsc(): expected error      ', s_Fails( {|| BAsc() } ), .T. )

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
