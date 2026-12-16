/*
 * $DOC$
 * $NAME$
 * Chr()
 *
 * $ONELINER$
 * Return the character of a Unicode code
 *
 * $SYNTAX$
 * Chr( nCode ) --> cChar
 *
 * $ARGUMENTS$
 * `nCode`: the Unicode code of the character.
 *
 * $RETURNS$
 * A string with this one character. An empty string for a negative number.
 *
 * $DESCRIPTION$
 * Chr() makes characters that are not on the keyboard, such as the tab
 * `Chr( 9 )` or the line end `Chr( 13 ) + Chr( 10 )`. Asc() does the
 * reverse.
 *
 * $NOTES$
 * The character is written in UTF-8, so from the code 128 up it takes two to
 * four bytes. To get one byte of any value use BChr().
 *
 * `nCode` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Chr( 65 )                   OK
 * Chr( 32 )                   OK
 * Asc( Chr( 0 ) )             OK
 * Len( Chr( 0 ) )             OK
 * Asc( Chr( 196 ) )           OK
 * Len( Chr( 196 ) )           OK
 * Chr( 256 )                 OK
 * Chr( 257 )                 OK
 * Chr( -1 )                  OK
 * All codes 0..255            OK
 * Chr( "A" ): expected error  OK
 * Chr(): expected error       OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Asc(), BChr(), Inkey()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Chr( 65 )                   ', Chr( 65 ), "A" )
   s_Check( 'Chr( 32 )                   ', Chr( 32 ), " " )
   s_Check( 'Asc( Chr( 0 ) )             ', Asc( Chr( 0 ) ), 0 )
   s_Check( 'Len( Chr( 0 ) )             ', Len( Chr( 0 ) ), 1 )
   s_Check( 'Asc( Chr( 196 ) )           ', Asc( Chr( 196 ) ), 196 )
   s_Check( 'Len( Chr( 196 ) )           ', Len( Chr( 196 ) ), 1 )
   s_Check( 'Chr( 256 )                 ', Chr( 256 ), "Ā" )
   s_Check( 'Chr( 257 )                 ', Chr( 257 ), "ā" )
   s_Check( 'Chr( -1 )                  ', Chr( -1 ), "" )
   s_Check( 'All codes 0..255            ', s_AllCodes(), .T. )
   s_Check( 'Chr( "A" ): expected error  ', s_Fails( {|| Chr( "A" ) } ), .T. )
   s_Check( 'Chr(): expected error       ', s_Fails( {|| Chr() } ), .T. )

RETURN

STATIC FUNCTION s_AllCodes()

   LOCAL n

   FOR n := 0 TO 255
      IF Len( Chr( n ) ) != 1 .OR. Asc( Chr( n ) ) != n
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
