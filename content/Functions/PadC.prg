/*
 * $DOC$
 * $NAME$
 * PadC()
 *
 * $ONELINER$
 * Center a string in a given length
 *
 * $SYNTAX$
 * PadC( cString, nLength, [cFillChar] ) --> cPaddedString
 *
 * $ARGUMENTS$
 * `cString`: the string to center.
 * `nLength`: the length of the result, in characters.
 * `cFillChar`: the character to pad with. Only its first character is
 * used. Omitted or empty, a space is used.
 *
 * $RETURNS$
 * A string of exactly `nLength` characters. An empty string when `nLength`
 * is 0 or less.
 *
 * $DESCRIPTION$
 * PadC() puts fill characters on both sides of `cString` until it has
 * `nLength` characters. When the number of fill characters is odd, the
 * right side gets one more.
 *
 * PadC() counts characters, not bytes. The fill character can be any UTF-8
 * character, such as "·" or "ł".
 *
 * A string that is too long is cut. Its first `nLength` characters stay.
 *
 * $NOTES$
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
 * PadL(), PadR(), Pad(), PadLeft(), PadRight(), AllTrim()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'PadC( "ab", 6 )                ', PadC( "ab", 6 ), "  ab  " )
   s_Check( 'PadC( "ab", 5 )                ', PadC( "ab", 5 ), " ab  " )
   s_Check( 'PadC( "ab", 7, "*" )           ', PadC( "ab", 7, "*" ), "**ab***" )
   s_Check( 'PadC( "żaba", 8, "ł" )         ', PadC( "żaba", 8, "ł" ), "łłżabałł" )
   s_Check( 'PadC( "ab", 4, "-+" )          ', PadC( "ab", 4, "-+" ), "-ab-" )
   s_Check( 'PadC( "żaba", 2 )              ', PadC( "żaba", 2 ), "ża" )
   s_Check( 'PadC( "xDev", -1 )             ', PadC( "xDev", -1 ), "" )
   s_Check( 'PadC( 1, 4 ): expected error   ', s_Fails( {|| PadC( 1, 4 ) } ), .T. )
   s_Check( 'PadC( "a" ): expected error    ', s_Fails( {|| PadC( "a" ) } ), .T. )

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
