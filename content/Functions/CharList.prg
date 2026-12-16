/*
 * $DOC$
 * $NAME$
 * CharList()
 *
 * $ONELINER$
 * Remove duplicate characters from a string
 *
 * $SYNTAX$
 * CharList( cString ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to read.
 *
 * $RETURNS$
 * Each character of the string once, in the order in which they first
 * occur.
 *
 * $DESCRIPTION$
 * CharList() answers the question which characters a string has.
 * `Len( CharList( cString ) )` is the number of different ones.
 *
 * CharSList() does the same and sorts the result. CharOne() removes only
 * characters that stand next to each other.
 *
 * $NOTES$
 * Upper and lower case letters are different characters.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharList( "mississippi" ) OK
 * CharList( "" )            OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharNoList(), CharOne(), CharSList()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharList( "mississippi" ) ', CharList( "mississippi" ), "misp" )
   Check( 'CharList( "" )            ', CharList( "" ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
