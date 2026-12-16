/*
 * $DOC$
 * $NAME$
 * IsXDigit()
 *
 * $ONELINER$
 * Check if the first character of a string is a hexadecimal digit
 *
 * $SYNTAX$
 * IsXDigit( cString ) --> lIsHexDigit
 *
 * $ARGUMENTS$
 * `cString`: the string to check.
 *
 * $RETURNS$
 * `.T.` when the first character is a hexadecimal digit, `.F.` when it is
 * not.
 *
 * $DESCRIPTION$
 * Hexadecimal digits are 0 to 9 and the letters A to F, upper or lower case.
 * `CToN( cText, 16 )` turns such a text into a number.
 *
 * $NOTES$
 * Only the first character counts. An empty string gives `.F.`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * cHex                OK
 * IsXDigit( "g" )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CToN(), IsAlNum(), IsDigit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cHex := ""
   LOCAL i

   FOR i := 0 TO 255
      IF IsXDigit( Chr( i ) )
         cHex += Chr( i )
      ENDIF
   NEXT

   Check( 'cHex                ', cHex, "0123456789ABCDEFabcdef" )
   Check( 'IsXDigit( "g" )     ', IsXDigit( "g" ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
