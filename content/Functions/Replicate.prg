/*
 * $DOC$
 * $NAME$
 * Replicate()
 *
 * $ONELINER$
 * Return a string repeated a given number of times
 *
 * $SYNTAX$
 * Replicate( cString, nCount ) --> cRepeatedString
 *
 * $ARGUMENTS$
 * `cString`: the text to repeat.
 * `nCount`: the number of repetitions.
 *
 * $RETURNS$
 * `cString` repeated `nCount` times. An empty string when `nCount` is 0 or
 * negative, or when `cString` is empty.
 *
 * $DESCRIPTION$
 * Replicate() makes lines, frames and fillers, such as Replicate( "-", 40 ).
 * `cString` can be longer than one character, and it can hold UTF-8
 * characters of any size or binary bytes.
 *
 * $NOTES$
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
 * Space(), PadLeft(), PadRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Replicate( "ab", 3 )              ', Replicate( "ab", 3 ), "ababab" )
   s_Check( 'Replicate( "-", 5 )               ', Replicate( "-", 5 ), "-----" )
   s_Check( 'Replicate( "ż", 3 )               ', Replicate( "ż", 3 ), "żżż" )
   s_Check( 'Replicate( "x", 0 )               ', Replicate( "x", 0 ), "" )
   s_Check( 'Replicate( "x", -2 )              ', Replicate( "x", -2 ), "" )
   s_Check( 'Replicate( "", 5 )                ', Replicate( "", 5 ), "" )
   s_Check( 'BLen( Replicate( BChr( 0 ), 4 ) ) ', BLen( Replicate( BChr( 0 ), 4 ) ), 4 )
   s_Check( 'Replicate( 1, 2 ): expected error ', s_Fails( {|| Replicate( 1, 2 ) } ), .T. )
   s_Check( 'Replicate( "a" ): expected error  ', s_Fails( {|| Replicate( "a" ) } ), .T. )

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
