/*
 * $DOC$
 * $NAME$
 * PosUpper()
 *
 * $ONELINER$
 * Return the position of the first upper case letter in a character string
 *
 * $SYNTAX$
 * PosUpper( cString, [lNoUpper], [nSkipChars] ) --> nPos
 *
 * $ARGUMENTS$
 * `cString`: the string to search.
 *
 * `lNoUpper`: `.T.` looks for the first character that is not an upper case
 * letter. The default is `.F.`.
 *
 * `nSkipChars`: how many characters at the beginning to pass over, 0 by
 * default.
 *
 * $RETURNS$
 * The position of the first upper case letter, counted from the beginning of
 * the string. 0 when there is none.
 *
 * $DESCRIPTION$
 * `PosUpper( cString ) == 0` means that the string has no upper case letters.
 * With `nSkipChars` set to the last result PosUpper() finds the next one.
 *
 * $NOTES$
 * Digits and signs are not upper case letters.
 *
 * The position counts characters, not bytes.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosUpper( cName )          OK
 * PosUpper( cName, .T. )     OK
 * PosUpper( cName, .F., 3 )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * IsUpper(), PosAlpha(), PosLower()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cName := "mcDonald"

   Check( 'PosUpper( cName )          ', PosUpper( cName ), 3 )
   Check( 'PosUpper( cName, .T. )     ', PosUpper( cName, .T. ), 1 )
   Check( 'PosUpper( cName, .F., 3 )  ', PosUpper( cName, .F., 3 ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
