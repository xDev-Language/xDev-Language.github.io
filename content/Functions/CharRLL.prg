/*
 * $DOC$
 * $NAME$
 * CharRLL()
 *
 * $ONELINER$
 * Rotate the bits of the characters in a string to the left
 *
 * $SYNTAX$
 * CharRLL( cString, nShift ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `nShift`: how many places. 8 places are a full turn. A negative number
 * means 0.
 *
 * $RETURNS$
 * A string of the same length.
 *
 * $DESCRIPTION$
 * CharRLL() rotates the 8 bits of each byte to the left. The bits that leave
 * on the left come back on the right, so none is lost. CharRLR() with the
 * same `nShift` gives the old string back.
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
 * Asc( cShift )                    OK
 * Asc( SubStr( cShift, 2 ) )       OK
 * CharRLR( CharRLL( "xDev", 3 ), 3 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BitRotate(), CharRLR(), CharSHL()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cShift := CharRLL( "AB", 2 )

   Check( 'Asc( cShift )                    ', Asc( cShift ), 5 )
   Check( 'Asc( SubStr( cShift, 2 ) )       ', Asc( SubStr( cShift, 2 ) ), 9 )
   Check( 'CharRLR( CharRLL( "xDev", 3 ), 3 ) ', CharRLR( CharRLL( "xDev", 3 ), 3 ), "xDev" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
