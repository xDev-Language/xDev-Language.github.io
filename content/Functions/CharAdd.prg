/*
 * $DOC$
 * $NAME$
 * CharAdd()
 *
 * $ONELINER$
 * Create a string from the sum of ASCII codes of two strings
 *
 * $SYNTAX$
 * CharAdd( cString1, cString2 ) --> cResult
 *
 * $ARGUMENTS$
 * `cString1`: the string to change. Given with `@`, it also gets the result.
 *
 * `cString2`: the string to add. When it is shorter, it repeats.
 *
 * $RETURNS$
 * A string as long as `cString1`.
 *
 * $DESCRIPTION$
 * CharAdd() adds the codes of the bytes at the same place. A sum above 255
 * starts again from 0, so adding `BChr( 255 )` subtracts 1.
 *
 * CharSub() with the same `cString2` gives the old string back.
 *
 * $NOTES$
 * CharAdd() works on bytes. A letter outside ASCII has more than one byte,
 * so the result is then not text. For a byte from 128 up use BChr(), because
 * Chr() gives two bytes there.
 *
 * An empty `cString2` changes nothing.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharAdd( "01234", Chr( 1 ) )   OK
 * CharAdd( "12345", Chr( 255 ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * BChr(), CharSub(), CharXOR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharAdd( "01234", Chr( 1 ) )    ', CharAdd( "01234", Chr( 1 ) ), "12345" )
   Check( 'CharAdd( "12345", BChr( 255 ) ) ', CharAdd( "12345", BChr( 255 ) ), "01234" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
