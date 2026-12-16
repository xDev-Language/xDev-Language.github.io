/*
 * $DOC$
 * $NAME$
 * PosAlpha()
 *
 * $ONELINER$
 * Return the position of the first alphabetic characters in a character string
 *
 * $SYNTAX$
 * PosAlpha( cString, [lNoAlpha], [nSkipChars] ) --> nPos
 *
 * $ARGUMENTS$
 * `cString`: the string to search.
 *
 * `lNoAlpha`: `.T.` looks for the first character that is not a letter. The
 * default is `.F.`.
 *
 * `nSkipChars`: how many characters at the beginning to pass over, 0 by
 * default.
 *
 * $RETURNS$
 * The position of the first letter, counted from the beginning of the
 * string. 0 when there is none.
 *
 * $DESCRIPTION$
 * PosAlpha() finds where the letters begin or, with `lNoAlpha`, where they
 * end. This splits a text such as `"UKLM123"` into a name and a number.
 *
 * $NOTES$
 * The position counts characters, not bytes.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosAlpha( cString )          OK
 * PosAlpha( cString, .T. )     OK
 * PosAlpha( cString, .F., 2 )  OK
 * PosAlpha( "2026" )           OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * IsAlpha(), PosLower(), PosRange(), PosUpper()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cString := "UKLM123"

   Check( 'PosAlpha( cString )          ', PosAlpha( cString ), 1 )
   Check( 'PosAlpha( cString, .T. )     ', PosAlpha( cString, .T. ), 5 )
   Check( 'PosAlpha( cString, .F., 2 )  ', PosAlpha( cString, .F., 2 ), 3 )
   Check( 'PosAlpha( "2026" )           ', PosAlpha( "2026" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
