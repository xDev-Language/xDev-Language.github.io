/*
 * $DOC$
 *
 * $NAME$
 * StrPoke()
 *
 * $ONELINER$
 * Replace the character at a position with the character of a Unicode code
 *
 * $SYNTAX$
 * StrPoke( [@]cString, nPos, nCode ) --> cString
 *
 * $ARGUMENTS$
 * `cString`: a UTF-8 text. Pass it by reference to update the variable as well.
 * `nPos`: the character position counted from 1. Its fractional part is discarded towards zero.
 * `nCode`: the Unicode code of the new character, a whole number from 0 to 1114111 (0x10FFFF).
 *
 * $RETURNS$
 * The text with the character replaced, or the original text when the position is outside
 * it.
 *
 * $DESCRIPTION$
 * StrPoke() counts characters, not bytes. The new character is written in UTF-8, so the
 * number of characters stays the same, but the number of bytes may change:
 * `StrPoke( "abc", 2, 261 )` gives "aąc", which has 4 bytes.
 *
 * A position below 1, a position past the last character and an empty text return the text
 * unchanged. `nCode` 0 writes Chr( 0 ).
 *
 * Passing cString by value leaves the variable unchanged. Passing @cString also stores the
 * result in the variable, but only when a character was replaced. Other variables that
 * hold the old text keep it.
 *
 * BPoke() replaces a single byte.
 *
 * $NOTES$
 * A missing argument or a wrong type raises error 1102. `nCode` is checked first: a negative
 * number, a number above 1114111, a number with a fractional part and a code from 55296 to
 * 57343 (0xD800 to 0xDFFF, the surrogates) raise error 1102 even for a position outside the
 * text.
 *
 * StrPoke() decodes the text from the start up to the position. A broken UTF-8 sequence
 * before or at the position, for example a lone BChr( 255 ), raises error 1102.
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
 * StrPeek(), BPoke(), Chr(), Stuff(), StrIsUTF8()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cOriginal := "ABC"
   LOCAL cCopy := cOriginal
   LOCAL cResult

   s_Check( 'Replace first', StrPoke( "ABC", 1, 88 ), "XBC" )
   s_Check( 'Replace last', StrPoke( "ABC", 3, 90 ), "ABZ" )
   s_Check( 'Fractional position', StrPoke( "ABC", 1.9, 88 ), "XBC" )
   s_Check( 'Two-byte character in', StrPoke( "abc", 2, 261 ), "aąc" )
   s_Check( 'Byte length grows', BLen( StrPoke( "abc", 2, 261 ) ), 4 )
   s_Check( 'Character count stays', Len( StrPoke( "abc", 2, 261 ) ), 3 )
   s_Check( 'Two-byte character out', StrPoke( "żab", 1, 122 ), "zab" )
   s_Check( 'Character after a two-byte one', StrPoke( "żab", 2, 101 ), "żeb" )
   s_Check( 'Three-byte character', StrPoke( "a", 1, 8364 ), "€" )
   s_Check( 'Largest code', StrPeek( StrPoke( "a", 1, 1114111 ), 1 ), 1114111 )
   s_Check( 'Empty string', StrPoke( "", 1, 65 ), "" )
   s_Check( 'Zero position', StrPoke( "ABC", 0, 88 ), "ABC" )
   s_Check( 'Beyond end', StrPoke( "ąb", 3, 88 ), "ąb" )
   s_Check( 'Huge position', StrPoke( "ABC", 1e30, 88 ), "ABC" )
   cResult := StrPoke( cOriginal, 2, 88 )
   s_Check( 'By-value result', cResult, "AXC" )
   s_Check( 'Original preserved', cOriginal, "ABC" )
   cResult := StrPoke( @cOriginal, 2, 0 )
   s_Check( 'By-reference result', cResult, "A" + Chr( 0 ) + "C" )
   s_Check( 'Reference updated', cOriginal, cResult )
   s_Check( 'Old copy preserved', cCopy, "ABC" )
   cOriginal := "ABC"
   StrPoke( @cOriginal, 9, 88 )
   s_Check( 'Reference kept outside the text', cOriginal, "ABC" )
   s_Check( 'Expected error: negative code', s_ErrorCode( {|| StrPoke( "ABC", 1, -1 ) } ), 1102 )
   s_Check( 'Expected error: code too big', s_ErrorCode( {|| StrPoke( "ABC", 1, 1114112 ) } ), 1102 )
   s_Check( 'Expected error: fractional code', s_ErrorCode( {|| StrPoke( "ABC", 2, 88.9 ) } ), 1102 )
   s_Check( 'Expected error: surrogate code', s_ErrorCode( {|| StrPoke( "ABC", 1, 55296 ) } ), 1102 )
   s_Check( 'Expected error: bad code, bad position', s_ErrorCode( {|| StrPoke( "ABC", 9, -1 ) } ), 1102 )
   s_Check( 'Expected error: broken UTF-8', s_ErrorCode( {|| StrPoke( BChr( 255 ), 1, 65 ) } ), 1102 )
   s_Check( 'Expected error: text type', s_ErrorCode( {|| StrPoke( 1, 1, 65 ) } ), 1102 )
   s_Check( 'Expected error: missing code', s_ErrorCode( {|| StrPoke( "ABC", 1 ) } ), 1102 )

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
