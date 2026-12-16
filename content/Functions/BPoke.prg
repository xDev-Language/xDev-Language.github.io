/*
 * $DOC$
 * $NAME$
 * BPoke()
 *
 * $ONELINER$
 * Change the byte at a position of a string
 *
 * $SYNTAX$
 * BPoke( [@]cString, nPos, nByte ) --> cNewString
 *
 * $ARGUMENTS$
 * `cString`: the string to change. Pass it by reference with `@` to change
 * the variable too.
 * `nPos`: the byte position, counted from 1. Its fractional part is
 * dropped.
 * `nByte`: the new value of the byte, from 0 to 255. Its fractional part is
 * dropped.
 *
 * $RETURNS$
 * A copy of `cString` with the byte at `nPos` set to `nByte`. When `nPos` is
 * outside the string, `cString` unchanged.
 *
 * $DESCRIPTION$
 * BPoke() writes one byte of a string. The position counts bytes, not
 * characters, and the length of the string stays the same.
 *
 * Without `@` the variable passed as `cString` keeps its old value and only
 * the return value has the new byte. With `@cString` the variable gets the
 * new string as well.
 *
 * A position below 1, after the last byte, or in an empty string changes
 * nothing. BPoke() then returns `cString` as it is, and a variable passed
 * with `@` keeps its value.
 *
 * $NOTES$
 * BPoke() can change one byte of a UTF-8 character. The result is then
 * another character or no valid text at all. StrIsUTF8() checks this.
 *
 * `nByte` is checked first, also when `nPos` is outside the string.
 * `cString` that is not a string, `nPos` that is missing or not a number,
 * and `nByte` that is missing, not a number, below 0 or above 255 raise
 * error 1102.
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
 * BPeek(), BChr(), BLen(), BStuff(), BSubStr(), StrPoke(), StrIsUTF8()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText

   // Change one byte
   s_Check( 'Second byte', BPoke( "ABC", 2, 120 ), "AxC" )
   s_Check( 'Last byte', BPoke( "ABC", 3, 33 ), "AB!" )
   s_Check( 'Fractional position', BPoke( "ABC", 2.9, 120 ), "AxC" )
   s_Check( 'Fractional byte', BPoke( "ABC", 1, 120.9 ), "xBC" )
   s_Check( 'Byte 255', BPoke( "ABC", 1, 255 ), BChr( 255 ) + "BC" )
   s_Check( 'Zero byte keeps the length', BLen( BPoke( "ABC", 2, 0 ) ), 3 )
   s_Check( 'Zero byte is stored', BPeek( BPoke( "ABC", 2, 0 ), 2 ), 0 )

   // Without @ the variable does not change
   cText := "ABC"
   s_Check( 'Return value without @', BPoke( cText, 1, 97 ), "aBC" )
   s_Check( 'Variable without @', cText, "ABC" )

   // With @ the variable changes too
   cText := "ABC"
   s_Check( 'Return value with @', BPoke( @cText, 1, 97 ), "aBC" )
   s_Check( 'Variable with @', cText, "aBC" )

   // Positions outside the string change nothing
   s_Check( 'Position 0', BPoke( "ABC", 0, 120 ), "ABC" )
   s_Check( 'Negative position', BPoke( "ABC", -1, 120 ), "ABC" )
   s_Check( 'After the end', BPoke( "ABC", 4, 120 ), "ABC" )
   s_Check( 'Empty string', BPoke( "", 1, 120 ), "" )
   cText := "ABC"
   BPoke( @cText, 4, 120 )
   s_Check( 'Variable with @ after the end', cText, "ABC" )

   // UTF-8 characters
   s_Check( 'Second byte of a UTF-8 character', BPoke( "ą", 2, 135 ), "ć" )
   s_Check( 'Broken UTF-8 character', StrIsUTF8( BPoke( "ą", 1, 65 ) ), .F. )

   // Wrong arguments
   s_Check( 'Expected error: byte 256', s_ErrorCode( {|| BPoke( "ABC", 1, 256 ) } ), 1102 )
   s_Check( 'Expected error: byte -1', s_ErrorCode( {|| BPoke( "ABC", 1, -1 ) } ), 1102 )
   s_Check( 'Expected error: byte 255.5', s_ErrorCode( {|| BPoke( "ABC", 1, 255.5 ) } ), 1102 )
   s_Check( 'Expected error: bad byte after the end', s_ErrorCode( {|| BPoke( "ABC", 9, 300 ) } ), 1102 )
   s_Check( 'Expected error: byte is a string', s_ErrorCode( {|| BPoke( "ABC", 1, "x" ) } ), 1102 )
   s_Check( 'Expected error: missing byte', s_ErrorCode( {|| BPoke( "ABC", 1 ) } ), 1102 )
   s_Check( 'Expected error: position is a string', s_ErrorCode( {|| BPoke( "ABC", "1", 65 ) } ), 1102 )
   s_Check( 'Expected error: string is a number', s_ErrorCode( {|| BPoke( 1, 1, 65 ) } ), 1102 )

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
