/*
 * $DOC$
 * $NAME$
 * CountLeft()
 *
 * $ONELINER$
 * Count a specified character on the left side of a string
 *
 * $SYNTAX$
 * CountLeft( cString, [xChar] ) --> nCount
 *
 * $ARGUMENTS$
 * `cString`: the string to read.
 *
 * `xChar`: the character to count, as a string or a code. The default is a
 * space.
 *
 * $RETURNS$
 * How many times the character stands at the beginning of the string.
 *
 * $DESCRIPTION$
 * CountLeft() stops at the first other character. It gives the indent of a
 * line or the number of leading zeros. RemLeft() removes these characters.
 *
 * $NOTES$
 * Of a longer `xChar` only the first character is used.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CountLeft( "   Indented" )    OK
 * CountLeft( "000123", "0" )    OK
 * CountLeft( "xDev" )           OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CountRight(), RemLeft()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CountLeft( "   Indented" )    ', CountLeft( "   Indented" ), 3 )
   Check( 'CountLeft( "000123", "0" )    ', CountLeft( "000123", "0" ), 3 )
   Check( 'CountLeft( "xDev" )           ', CountLeft( "xDev" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
