/*
 * $DOC$
 * $NAME$
 * PosLower()
 *
 * $ONELINER$
 * Return the position of the first lower case letter in a character string
 *
 * $SYNTAX$
 * PosLower( cString, [lNoLower], [nSkipChars] ) --> nPos
 *
 * $ARGUMENTS$
 * `cString`: the string to search.
 *
 * `lNoLower`: `.T.` looks for the first character that is not a lower case
 * letter. The default is `.F.`.
 *
 * `nSkipChars`: how many characters at the beginning to pass over, 0 by
 * default.
 *
 * $RETURNS$
 * The position of the first lower case letter, counted from the beginning of
 * the string. 0 when there is none.
 *
 * $DESCRIPTION$
 * `PosLower( cString ) == 0` means that the string has no lower case letters.
 * With `nSkipChars` set to the last result PosLower() finds the next one.
 *
 * $NOTES$
 * Digits and signs are not lower case letters.
 *
 * The position counts characters, not bytes.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosLower( cString )          OK
 * PosLower( cString, .T. )     OK
 * PosLower( cString, .F., 7 )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * IsLower(), PosAlpha(), PosUpper()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cString := "123ABCuabc"

   Check( 'PosLower( cString )          ', PosLower( cString ), 7 )
   Check( 'PosLower( cString, .T. )     ', PosLower( cString, .T. ), 1 )
   Check( 'PosLower( cString, .F., 7 )  ', PosLower( cString, .F., 7 ), 8 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
