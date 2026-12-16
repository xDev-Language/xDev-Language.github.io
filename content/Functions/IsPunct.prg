/*
 * $DOC$
 * $NAME$
 * IsPunct()
 *
 * $ONELINER$
 * Check if the first character of a string is a punctuation character
 *
 * $SYNTAX$
 * IsPunct( cString ) --> lIsPunctuationChar
 *
 * $ARGUMENTS$
 * `cString`: the string to check.
 *
 * $RETURNS$
 * `.T.` when the first character is an ASCII sign, `.F.` when it is not.
 *
 * $DESCRIPTION$
 * Signs are all the printable ASCII characters other than letters, digits
 * and the space. There are 32 of them. Besides the punctuation marks they
 * are for example `+`, `$`, `@` and `_`.
 *
 * $NOTES$
 * Only the first character counts. An empty string gives `.F.`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Len( cPunct )   OK
 * IsPunct( "," )  OK
 * IsPunct( "a" )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * IsAlNum(), IsGraph(), IsSpace()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cPunct := ""
   LOCAL i

   FOR i := 32 TO 126
      IF IsPunct( Chr( i ) )
         cPunct += Chr( i )
      ENDIF
   NEXT

   Check( 'Len( cPunct )   ', Len( cPunct ), 32 )
   Check( 'IsPunct( "," )  ', IsPunct( "," ), .T. )
   Check( 'IsPunct( "a" )  ', IsPunct( "a" ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
