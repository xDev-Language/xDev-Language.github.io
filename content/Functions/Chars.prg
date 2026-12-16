/*
 * $DOC$
 * $NAME$
 * Chars()
 *
 * $ONELINER$
 * Split a string into an array of its characters
 *
 * $SYNTAX$
 * Chars( cString ) --> aChars
 *
 * $ARGUMENTS$
 * `cString`: the string to split.
 *
 * $RETURNS$
 * A new array with one string for each character of `cString`, in order.
 * An empty array for an empty string.
 *
 * $DESCRIPTION$
 * Chars() works on characters, not on bytes. Each element holds the bytes
 * of one UTF-8 character, so `Chars( "żółć" )` gives four elements of two
 * bytes each.
 *
 * Each Unicode code is one element. A combining mark, such as the accent in
 * `"e" + Chr( 769 )`, is an element of its own and is not joined to the
 * letter before it.
 *
 * A byte that is not correct UTF-8 is an element of its own and is kept
 * unchanged, as SubStr() keeps it. The next byte starts the next element.
 *
 * Joining all elements gives `cString` back, byte for byte. The number of
 * elements is the number of characters that AscPos() and SubStr() count.
 *
 * $NOTES$
 * A `cString` that is missing or not a string raises argument error 1102.
 *
 * The example deliberately calls the function with invalid arguments.
 * These calls must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues. A missing or different error fails
 * the check labelled 'Expected argument error'.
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
 * AscPos(), Len(), SubStr()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'ASCII text', s_Same( Chars( "abc" ), { "a", "b", "c" } ), .T. )
   s_Check( 'UTF-8 text', s_Same( Chars( "żółć" ), { "ż", "ó", "ł", "ć" } ), .T. )
   s_Check( 'Four-byte character', s_Same( Chars( "a" + Chr( 128512 ) ), { "a", Chr( 128512 ) } ), .T. )
   s_Check( 'Combining mark', s_Same( Chars( "e" + Chr( 769 ) ), { "e", Chr( 769 ) } ), .T. )
   s_Check( 'Broken byte', s_Same( Chars( "A" + BChr( 255 ) + "B" ), { "A", BChr( 255 ), "B" } ), .T. )
   s_Check( 'Cut UTF-8 character', s_Same( Chars( BChr( 197 ) + "A" ), { BChr( 197 ), "A" } ), .T. )
   s_Check( 'Zero byte', s_Same( Chars( Chr( 0 ) ), { Chr( 0 ) } ), .T. )
   s_Check( 'Empty string', s_Same( Chars( "" ), {} ), .T. )
   s_Check( 'Joined back', s_Join( Chars( "xDev żółć" ) ), "xDev żółć" )

   s_Check( 'Expected argument error: non-string', s_ErrorCode( {|| Chars( 1 ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| Chars() } ), 1102 )

RETURN

STATIC FUNCTION s_Same( aResult, aExpected )

   LOCAL nItem

   IF ValType( aResult ) != "A" .OR. Len( aResult ) != Len( aExpected )
      RETURN .F.
   ENDIF

   FOR nItem := 1 TO Len( aResult )
      IF !( ValType( aResult[ nItem ] ) == "C" .AND. aResult[ nItem ] == aExpected[ nItem ] )
         RETURN .F.
      ENDIF
   NEXT

RETURN .T.

STATIC FUNCTION s_Join( aChars )

   LOCAL cResult := ""
   LOCAL nItem

   FOR nItem := 1 TO Len( aChars )
      cResult += aChars[ nItem ]
   NEXT

RETURN cResult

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
