/*
 * $DOC$
 *
 * $NAME$
 * StrPeek()
 *
 * $ONELINER$
 * Read the Unicode code of the character at a position
 *
 * $SYNTAX$
 * StrPeek( cString, nPos ) --> nCode
 *
 * $ARGUMENTS$
 * `cString`: a UTF-8 text. It may contain Chr( 0 ).
 * `nPos`: the character position counted from 1. Its fractional part is discarded towards zero.
 *
 * $RETURNS$
 * The Unicode code of the character, or 0 when the position is outside the text.
 *
 * $DESCRIPTION$
 * StrPeek() counts characters, not bytes. "ą" is one character with the code 261, so
 * `StrPeek( "ą", 1 )` gives 261 and `StrPeek( "ą", 2 )` gives 0.
 *
 * A position below 1, a position past the last character and an empty text give 0. So 0
 * can mean a stored Chr( 0 ) or a position outside the text.
 *
 * The text is not changed. BPeek() reads a single byte.
 *
 * $NOTES$
 * A missing argument or a wrong type raises error 1102.
 *
 * StrPeek() decodes the text from the start up to the position. A broken UTF-8 sequence
 * before or at the position, for example a lone BChr( 255 ), raises error 1102. Broken
 * bytes after the position are not read.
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
 * BPeek(), StrPoke(), Asc(), Chr(), SubStr(), AscPos()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'First character', StrPeek( "ABC", 1 ), 65 )
   s_Check( 'Last character', StrPeek( "ABC", 3 ), 67 )
   s_Check( 'Fractional position', StrPeek( "ABC", 1.9 ), 65 )
   s_Check( 'Zero character', StrPeek( "A" + Chr( 0 ) + "B", 2 ), 0 )
   s_Check( 'Two-byte character', StrPeek( "ą", 1 ), 261 )
   s_Check( 'One character only', StrPeek( "ą", 2 ), 0 )
   s_Check( 'Character after a two-byte one', StrPeek( "żb", 2 ), 98 )
   s_Check( 'Three-byte character', StrPeek( "a€", 2 ), 8364 )
   s_Check( 'Same as Asc() of SubStr()', StrPeek( "Gdańsk", 4 ), Asc( SubStr( "Gdańsk", 4, 1 ) ) )
   s_Check( 'Empty string', StrPeek( "", 1 ), 0 )
   s_Check( 'Zero position', StrPeek( "ABC", 0 ), 0 )
   s_Check( 'Negative position', StrPeek( "ABC", -1 ), 0 )
   s_Check( 'Beyond end', StrPeek( "ABC", 4 ), 0 )
   s_Check( 'Huge position', StrPeek( "ABC", 1e30 ), 0 )
   s_Check( 'Broken bytes after the position', StrPeek( "A" + BChr( 255 ), 1 ), 65 )
   s_Check( 'Expected error: broken UTF-8', s_ErrorCode( {|| StrPeek( BChr( 255 ), 1 ) } ), 1102 )
   s_Check( 'Expected error: text type', s_ErrorCode( {|| StrPeek( 1, 1 ) } ), 1102 )
   s_Check( 'Expected error: position type', s_ErrorCode( {|| StrPeek( "ABC", "1" ) } ), 1102 )
   s_Check( 'Expected error: missing position', s_ErrorCode( {|| StrPeek( "ABC" ) } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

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
