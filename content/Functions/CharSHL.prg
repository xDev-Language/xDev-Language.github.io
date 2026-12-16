/*
 * $DOC$
 * $NAME$
 * CharSHL()
 *
 * $ONELINER$
 * Shift the bits of the characters in a string to the left
 *
 * $SYNTAX$
 * CharSHL( cString, nShift ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `nShift`: how many places. From 8 up all the bits are lost. A negative
 * number means 0.
 *
 * $RETURNS$
 * A string of the same length.
 *
 * $DESCRIPTION$
 * CharSHL() moves the 8 bits of each byte to the left. The bits that leave
 * are lost and zeros come in on the right. One place is the code times 2,
 * as long as it fits in a byte.
 *
 * CharRLL() keeps the bits that leave.
 *
 * $NOTES$
 * The result is a string of bytes and not text for the screen.
 *
 * `cString` that is not a string, or `nShift` that is not a number, raises
 * an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Asc( cShift )                 OK
 * Asc( SubStr( cShift, 2 ) )    OK
 * CharSHL( "AB", 8 )            OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BitShift(), CharRLL(), CharSHR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cShift := CharSHL( "AB", 2 )

   Check( 'Asc( cShift )                 ', Asc( cShift ), 4 )
   Check( 'Asc( SubStr( cShift, 2 ) )    ', Asc( SubStr( cShift, 2 ) ), 8 )
   Check( 'CharSHL( "AB", 8 )            ', CharSHL( "AB", 8 ), Chr( 0 ) + Chr( 0 ) )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
