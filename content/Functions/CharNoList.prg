/*
 * $DOC$
 * $NAME$
 * CharNoList()
 *
 * $ONELINER$
 * Return a string of all characters not included in a string
 *
 * $SYNTAX$
 * CharNoList( [cString] ) --> cNotInString
 *
 * $ARGUMENTS$
 * `cString`: the characters to leave out. Without it none.
 *
 * $RETURNS$
 * All the characters with the codes 0 to 255 that are not in `cString`, in
 * the order of their codes.
 *
 * $DESCRIPTION$
 * CharNoList() turns a list of wanted characters into a list of unwanted
 * ones for a function that needs such a list. `CharNoList()` gives all 256
 * characters.
 *
 * $NOTES$
 * The result is UTF-8 text. The characters from 128 up have two bytes each.
 *
 * To keep only some characters of a string CharOnly() is simpler.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharRem( CharNoList( "XYZ" ), cString ) OK
 * Len( CharNoList() )                     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharList(), CharOnly(), CharRem()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cString := "ABXCDYEF"

   Check( 'CharRem( CharNoList( "XYZ" ), cString ) ', CharRem( CharNoList( "XYZ" ), cString ), "XY" )
   Check( 'Len( CharNoList() )                     ', Len( CharNoList() ), 256 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
