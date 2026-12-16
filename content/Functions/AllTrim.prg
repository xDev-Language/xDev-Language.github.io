/*
 * $DOC$
 * $NAME$
 * AllTrim()
 *
 * $ONELINER$
 * Remove leading and trailing spaces from a character string
 *
 * $SYNTAX$
 * AllTrim( cString ) --> cTrimString
 *
 * $ARGUMENTS$
 * `cString`: the string to trim.
 *
 * $RETURNS$
 * The string without the spaces at its beginning and end.
 *
 * $DESCRIPTION$
 * A character field of a table always has its full length and is filled with
 * spaces. AllTrim() leaves only the text. Spaces between words stay.
 *
 * $NOTES$
 * Only spaces are removed. Tabs and line ends stay.
 *
 * LTrim() works only at the beginning, RTrim() only at the end. RemAll()
 * removes any other character.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * AllTrim( cName )                    OK
 * "Hello, " + AllTrim( cName ) + "!"  OK
 * AllTrim( "  " )                     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * LTrim(), RemAll(), RTrim()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cName := "   Anna Kowalska   "

   Check( 'AllTrim( cName )                    ', AllTrim( cName ), "Anna Kowalska" )
   Check( '"Hello, " + AllTrim( cName ) + "!"  ', "Hello, " + AllTrim( cName ) + "!", "Hello, Anna Kowalska!" )
   Check( 'AllTrim( "  " )                     ', AllTrim( "  " ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
