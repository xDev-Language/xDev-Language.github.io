/*
 * $DOC$
 * $NAME$
 * NumAt()
 *
 * $ONELINER$
 * Count multiple occurrences of a substring within a string
 *
 * $SYNTAX$
 * NumAt( cSearch, cString, [nSkipChars] ) --> nCount
 *
 * $ARGUMENTS$
 * `cSearch`: the text to count.
 *
 * `cString`: the string to search.
 *
 * `nSkipChars`: how many characters at the beginning to pass over, 0 by
 * default.
 *
 * $RETURNS$
 * How many times the text occurs. 0 when it does not.
 *
 * $DESCRIPTION$
 * NumAt() counts without changing anything. The number of fields in a line
 * is the number of separators plus 1: `NumAt( ",", cLine ) + 1`.
 *
 * $NOTES$
 * The search goes on after the text that was found, so `"aa"` occurs twice
 * in `"aaaa"`.
 *
 * Upper and lower case letters are different.
 *
 * `cSearch` or `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * NumAt( ";", cLine ) + 1        OK
 * NumAt( "an", "banana" )        OK
 * NumAt( "aa", "aaaa" )          OK
 * NumAt( "an", "banana", 3 )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * At(), AtNum(), NumToken()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cLine := "Anna;Kowalska;Kraków;30-001"

   Check( 'NumAt( ";", cLine ) + 1        ', NumAt( ";", cLine ) + 1, 4 )
   Check( 'NumAt( "an", "banana" )        ', NumAt( "an", "banana" ), 2 )
   Check( 'NumAt( "aa", "aaaa" )          ', NumAt( "aa", "aaaa" ), 2 )
   Check( 'NumAt( "an", "banana", 3 )     ', NumAt( "an", "banana", 3 ), 1 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
