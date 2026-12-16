/*
 * $DOC$
 * $NAME$
 * Pad()
 *
 * $ONELINER$
 * Pad a string on the right to a given length
 *
 * $SYNTAX$
 * Pad( cString, nLength, [cFillChar] ) --> cPaddedString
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
 * Pad() is the same as PadR(). It adds fill characters behind `cString`
 * until it has `nLength` characters.
 *
 * Pad() counts characters, not bytes. The fill character can be any UTF-8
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
 * PadR(), PadL(), PadC(), PadRight(), PadLeft()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Pad( "xDev", 6 )               ', Pad( "xDev", 6 ), "xDev  " )
   s_Check( 'Pad( "żaba", 6, "." )          ', Pad( "żaba", 6, "." ), "żaba.." )
   s_Check( 'Pad( "ab", 4, "ł" )            ', Pad( "ab", 4, "ł" ), "abłł" )
   s_Check( 'Pad( "żaba", 2 )               ', Pad( "żaba", 2 ), "ża" )
   s_Check( 'Pad( "xDev", -1 )              ', Pad( "xDev", -1 ), "" )
   s_Check( 'Pad( 1, 4 ): expected error    ', s_Fails( {|| Pad( 1, 4 ) } ), .T. )
   s_Check( 'Pad( "a" ): expected error     ', s_Fails( {|| Pad( "a" ) } ), .T. )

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
