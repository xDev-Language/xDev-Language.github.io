/*
 * $DOC$
 * $NAME$
 * PadL()
 *
 * $ONELINER$
 * Pad a string on the left to a given length
 *
 * $SYNTAX$
 * PadL( cString, nLength, [cFillChar] ) --> cPaddedString
 *
 * $ARGUMENTS$
 * `cString`: the string to pad.
 * `nLength`: the length of the result, in characters.
 * `cFillChar`: the character to pad with. Only its first character is
 * used. Omitted or empty, a space is used.
 *
 * $RETURNS$
 * A string of exactly `nLength` characters. An empty string when `nLength`
 * is 0 or less.
 *
 * $DESCRIPTION$
 * PadL() puts fill characters in front of `cString` until it has `nLength`
 * characters. This aligns a text to the right or adds leading zeros.
 *
 * PadL() counts characters, not bytes. The fill character can be any UTF-8
 * character, such as "·" or "ł".
 *
 * A string that is too long is cut. Its first `nLength` characters stay,
 * the last ones are lost.
 *
 * $NOTES$
 * PadLeft() pads in the same way, but of a string that is too long it keeps
 * the last characters. PadLeft() also takes the fill character as a code.
 *
 * `cString` that is not a string, `nLength` that is missing or not a
 * number, or `cFillChar` that is given but not a string raise an argument
 * error.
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
 * PadR(), PadC(), Pad(), PadLeft(), PadRight(), Right(), Space()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'PadL( "xDev", 6 )                  ', PadL( "xDev", 6 ), "  xDev" )
   s_Check( 'PadL( "7", 3, "0" )                ', PadL( "7", 3, "0" ), "007" )
   s_Check( 'PadL( "żaba", 6, "." )             ', PadL( "żaba", 6, "." ), "..żaba" )
   s_Check( 'PadL( "ab", 4, "ł" )               ', PadL( "ab", 4, "ł" ), "łłab" )
   s_Check( 'PadL( "ab", 4, "-+" )              ', PadL( "ab", 4, "-+" ), "--ab" )
   s_Check( 'PadL( "123456", 4 )                ', PadL( "123456", 4 ), "1234" )
   s_Check( 'PadLeft( "123456", 4 )             ', PadLeft( "123456", 4 ), "3456" )
   s_Check( 'PadL( "xDev", -1 )                 ', PadL( "xDev", -1 ), "" )
   s_Check( 'PadL( 1, 4 ): expected error       ', s_Fails( {|| PadL( 1, 4 ) } ), .T. )
   s_Check( 'PadL( "a", 3, 48 ): expected error ', s_Fails( {|| PadL( "a", 3, 48 ) } ), .T. )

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
