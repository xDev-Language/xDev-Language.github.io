/*
 * $DOC$
 * $NAME$
 * Len()
 *
 * $ONELINER$
 * Return the number of characters of a string or the number of elements
 *
 * $SYNTAX$
 * Len( cString | aTarget | hTarget ) --> nCount
 *
 * $ARGUMENTS$
 * `cString`: the string to measure.
 * `aTarget`: the array to measure.
 * `hTarget`: the hash to measure.
 *
 * $RETURNS$
 * The number of characters of a string, the number of elements of an array
 * or the number of pairs of a hash.
 *
 * $DESCRIPTION$
 * Text in xDev is UTF-8, and Len() counts its characters, not its bytes.
 * Len( "żaba" ) is 4, although the string takes 5 bytes. BLen() returns the
 * number of bytes.
 *
 * A character is one Unicode code. A combining mark is a character of its
 * own, so "e" followed by the combining acute accent counts as 2. A byte
 * that is not part of a valid UTF-8 character counts as one character.
 *
 * For an array Len() counts only the elements of the first level.
 *
 * $NOTES$
 * A value that is not a string, an array or a hash raises error 1111.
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
 * BLen(), Left(), Right(), SubStr(), Stuff()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hFare := { "adult" => 2400, "child" => 1200 }

   s_Check( 'Len( "xDev" )                ', Len( "xDev" ), 4 )
   s_Check( 'Len( "" )                    ', Len( "" ), 0 )
   s_Check( 'Len( "żaba" )                ', Len( "żaba" ), 4 )
   s_Check( 'BLen( "żaba" )               ', BLen( "żaba" ), 5 )
   s_Check( 'Len( "😃" )                  ', Len( "😃" ), 1 )
   s_Check( 'Len( "e" + Chr( 769 ) )      ', Len( "e" + Chr( 769 ) ), 2 )
   s_Check( 'Len( "a" + BChr( 255 ) )     ', Len( "a" + BChr( 255 ) ), 2 )
   s_Check( 'Len( { 1, { 2, 3 } } )       ', Len( { 1, { 2, 3 } } ), 2 )
   s_Check( 'Len( hFare )                 ', Len( hFare ), 2 )
   s_Check( 'Len( 1 ): expected error     ', s_Fails( {|| Len( 1 ) } ), .T. )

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
