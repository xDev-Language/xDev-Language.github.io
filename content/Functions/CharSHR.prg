/*
 * $DOC$
 * $NAME$
 * CharSHR()
 *
 * $ONELINER$
 * Shift the bits of the characters in a string to the right
 *
 * $SYNTAX$
 * CharSHR( cString, nShift ) --> cResult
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
 * CharSHR() moves the 8 bits of each byte to the right. The bits that leave
 * are lost and zeros come in on the left. One place is the code divided by 2
 * without the rest.
 *
 * CharRLR() keeps the bits that leave.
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
 * Asc( cShift )              OK
 * Asc( SubStr( cShift, 2 ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BitShift(), CharRLR(), CharSHL()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cShift := CharSHR( "AB", 2 )

   Check( 'Asc( cShift )              ', Asc( cShift ), 16 )
   Check( 'Asc( SubStr( cShift, 2 ) ) ', Asc( SubStr( cShift, 2 ) ), 16 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
