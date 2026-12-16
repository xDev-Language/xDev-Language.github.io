/*
 * $DOC$
 * $NAME$
 * Space()
 *
 * $ONELINER$
 * Return a string of spaces
 *
 * $SYNTAX$
 * Space( nCount ) --> cSpaces
 *
 * $ARGUMENTS$
 * `nCount`: the number of spaces.
 *
 * $RETURNS$
 * A string of `nCount` spaces. An empty string when `nCount` is 0 or
 * negative.
 *
 * $DESCRIPTION$
 * Space() makes an empty field of a fixed width, for example the initial
 * value of a variable that GET edits, or a gap in aligned output.
 * Space( n ) is the same as Replicate( " ", n ).
 *
 * $NOTES$
 * `nCount` that is missing or not a number raises an argument error.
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
 * Replicate(), PadLeft(), PadRight(), Trim()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Space( 3 )                    ', Space( 3 ), "   " )
   s_Check( 'Space( 0 )                    ', Space( 0 ), "" )
   s_Check( 'Space( -1 )                   ', Space( -1 ), "" )
   s_Check( 'Len( Space( 10 ) )            ', Len( Space( 10 ) ), 10 )
   s_Check( 'Space( 4 ) == Replicate(...)  ', Space( 4 ) == Replicate( " ", 4 ), .T. )
   s_Check( '"x" + Space( 2 ) + "y"        ', "x" + Space( 2 ) + "y", "x  y" )
   s_Check( 'Space( "3" ): expected error  ', s_Fails( {|| Space( "3" ) } ), .T. )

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
