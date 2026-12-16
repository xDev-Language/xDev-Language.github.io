/*
 * $DOC$
 * $NAME$
 * CountRight()
 *
 * $ONELINER$
 * Count a specified character on the right side of a string
 *
 * $SYNTAX$
 * CountRight( cString, [xChar] ) --> nCount
 *
 * $ARGUMENTS$
 * `cString`: the string to read.
 *
 * `xChar`: the character to count, as a string or a code. The default is a
 * space.
 *
 * $RETURNS$
 * How many times the character stands at the end of the string.
 *
 * $DESCRIPTION$
 * CountRight() reads from the end and stops at the first other character. It
 * gives the number of trailing spaces or zeros. RemRight() removes these
 * characters.
 *
 * $NOTES$
 * Of a longer `xChar` only the first character is used.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CountRight( "1.500", "0" ) OK
 * CountRight( "xDev  " )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CountLeft(), RemRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CountRight( "1.500", "0" ) ', CountRight( "1.500", "0" ), 2 )
   Check( 'CountRight( "xDev  " )     ', CountRight( "xDev  " ), 2 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
