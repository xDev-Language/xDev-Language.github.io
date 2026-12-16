/*
 * $DOC$
 * $NAME$
 * CharRLR()
 *
 * $ONELINER$
 * Rotate the bits of the characters in a string to the right
 *
 * $SYNTAX$
 * CharRLR( cString, nShift ) --> cResult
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
 * CharRLR() rotates the 8 bits of each byte to the right. The bits that
 * leave on the right come back on the left, so none is lost. CharRLL() with
 * the same `nShift` gives the old string back.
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
 * CharRLR( "AB", 8 )         OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BitRotate(), CharRLL(), CharSHR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cShift := CharRLR( "AB", 2 )

   Check( 'BAsc( cShift )               ', BAsc( cShift ), 80 )
   Check( 'BAsc( BSubStr( cShift, 2 ) ) ', BAsc( BSubStr( cShift, 2 ) ), 144 )
   Check( 'CharRLR( "AB", 8 )           ', CharRLR( "AB", 8 ), "AB" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
