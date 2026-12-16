/*
 * $DOC$
 * $NAME$
 * BLen()
 *
 * $ONELINER$
 * Return the number of bytes of a string
 *
 * $SYNTAX$
 * BLen( cString ) --> nBytes
 *
 * $ARGUMENTS$
 * `cString`: the string to measure.
 *
 * $RETURNS$
 * The number of bytes. 0 for an empty string.
 *
 * $DESCRIPTION$
 * Len() counts the characters of a string. In UTF-8 a character takes one
 * to four bytes, so BLen() can be larger: Len( "żaba" ) is 4, while
 * BLen( "żaba" ) is 5. For ASCII text both give the same number.
 *
 * Use BLen() for binary data and wherever a size in bytes is needed, such
 * as a buffer, a file record or a network message.
 *
 * $NOTES$
 * A zero byte inside the string is counted like any other byte.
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
 * BAsc(), BAt(), BChr(), BLeft(), BRight(), BStuff(), BSubStr(), Len()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'BLen( "xDev" )              ', BLen( "xDev" ), 4 )
   s_Check( 'BLen( "" )                  ', BLen( "" ), 0 )
   s_Check( 'BLen( "żaba" )              ', BLen( "żaba" ), 5 )
   s_Check( 'Len( "żaba" )               ', Len( "żaba" ), 4 )
   s_Check( 'BLen( "😃" )                ', BLen( "😃" ), 4 )
   s_Check( 'BLen( "A" + Chr( 0 ) + "B" ) ', BLen( "A" + Chr( 0 ) + "B" ), 3 )
   s_Check( 'BLen( 1 ): expected error   ', s_Fails( {|| BLen( 1 ) } ), .T. )
   s_Check( 'BLen(): expected error      ', s_Fails( {|| BLen() } ), .T. )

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
