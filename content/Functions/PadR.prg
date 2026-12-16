/*
 * $DOC$
 * $NAME$
 * PadR()
 *
 * $ONELINER$
 * Pad a string on the right to a given length
 *
 * $SYNTAX$
 * PadR( cString, nLength, [cFillChar] ) --> cPaddedString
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
 * PadR() adds fill characters behind `cString` until it has `nLength`
 * characters. This gives columns of the same width.
 *
 * PadR() counts characters, not bytes. The fill character can be any UTF-8
 * character, such as "·" or "ł".
 *
 * A string that is too long is cut. Its first `nLength` characters stay.
 *
 * $NOTES$
 * Pad() is the same function.
 *
 * PadRight() also takes the fill character as a code.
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
 * Pad(), PadL(), PadC(), PadRight(), PadLeft(), Left(), Space()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'PadR( "xDev", 6 )                   ', PadR( "xDev", 6 ), "xDev  " )
   s_Check( 'PadR( "żaba", 6, "." )              ', PadR( "żaba", 6, "." ), "żaba.." )
   s_Check( 'PadR( "ab", 4, "ł" )                ', PadR( "ab", 4, "ł" ), "abłł" )
   s_Check( 'PadR( "ab", 4, "-+" )               ', PadR( "ab", 4, "-+" ), "ab--" )
   s_Check( 'PadR( "ab", 4, "" )                 ', PadR( "ab", 4, "" ), "ab  " )
   s_Check( 'PadR( "żaba", 2 )                   ', PadR( "żaba", 2 ), "ża" )
   s_Check( 'PadR( "xDev", 0 )                   ', PadR( "xDev", 0 ), "" )
   s_Check( 'PadR( "xDev", -1 )                  ', PadR( "xDev", -1 ), "" )
   s_Check( 'PadR( 1, 4 ): expected error        ', s_Fails( {|| PadR( 1, 4 ) } ), .T. )
   s_Check( 'PadR( "a" ): expected error         ', s_Fails( {|| PadR( "a" ) } ), .T. )
   s_Check( 'PadR( "a", 4, 48 ): expected error  ', s_Fails( {|| PadR( "a", 4, 48 ) } ), .T. )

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
