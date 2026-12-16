/*
 * $DOC$
 * $NAME$
 * FKLabel()
 *
 * $ONELINER$
 * Return the name of a function key
 *
 * $SYNTAX$
 * FKLabel( nFunctionKey ) --> cKeyLabel
 *
 * $ARGUMENTS$
 * `nFunctionKey`: the number of the function key, from 1 to FKMax(). A
 * number with decimals is cut to a whole number.
 *
 * $RETURNS$
 * The name of the key, `"F1"` to `"F40"`. An empty string for a number
 * below 1 or above 40.
 *
 * $DESCRIPTION$
 * FKLabel() builds the name of a function key from its number: the letter
 * F followed by the number. The names do not depend on the keyboard or on
 * the screen driver. FKMax() gives the number of function keys, 40.
 *
 * $NOTES$
 * FKLabel() does not need a screen driver.
 *
 * An argument that is missing or is not a number raises argument error
 * 1102. s_ErrorCode() in the example catches the error so that the example
 * continues.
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
 * FKMax(), Inkey(), SetKey()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lAll := .T.
   LOCAL n

   s_Check( 'FKLabel( 1 ) is "F1"                 ', FKLabel( 1 ), "F1" )
   s_Check( 'FKLabel( 12 ) is "F12"               ', FKLabel( 12 ), "F12" )
   s_Check( 'FKLabel( 40 ) is "F40"               ', FKLabel( 40 ), "F40" )

   // Numbers outside 1 to 40
   s_Check( 'FKLabel( 0 ) is empty                ', FKLabel( 0 ), "" )
   s_Check( 'FKLabel( 41 ) is empty               ', FKLabel( 41 ), "" )
   s_Check( 'FKLabel( -1 ) is empty               ', FKLabel( -1 ), "" )

   // Decimals are cut
   s_Check( 'FKLabel( 2.9 ) is "F2"               ', FKLabel( 2.9 ), "F2" )

   // Every key up to FKMax()
   FOR n := 1 TO FKMax()
      IF !( FKLabel( n ) == "F" + LTrim( Str( n ) ) )
         lAll := .F.
      ENDIF
   NEXT
   s_Check( 'F1 to F40 up to FKMax()              ', lAll, .T. )

   s_Check( 'Argument error 1102: no argument     ', s_ErrorCode( {|| FKLabel() } ), 1102 )
   s_Check( 'Argument error 1102: NIL             ', s_ErrorCode( {|| FKLabel( NIL ) } ), 1102 )
   s_Check( 'Argument error 1102: string          ', s_ErrorCode( {|| FKLabel( "1" ) } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
