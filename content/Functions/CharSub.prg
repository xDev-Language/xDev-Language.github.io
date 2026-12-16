/*
 * $DOC$
 * $NAME$
 * CharSub()
 *
 * $ONELINER$
 * Create a string by subtracting the ASCII codes of two strings
 *
 * $SYNTAX$
 * CharSub( cString1, cString2 ) --> cResult
 *
 * $ARGUMENTS$
 * `cString1`: the string to change. Given with `@`, it also gets the result.
 *
 * `cString2`: the string to subtract. When it is shorter, it repeats.
 *
 * $RETURNS$
 * A string as long as `cString1`.
 *
 * $DESCRIPTION$
 * CharSub() subtracts the codes of the characters at the same place. A
 * result below 0 goes on from 255 down.
 *
 * CharSub() is the reverse of CharAdd().
 *
 * $NOTES$
 * CharSub() works on bytes. A letter outside ASCII has more than one byte,
 * so the result is then not text.
 *
 * An empty `cString2` changes nothing.
 *
 * An argument that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharSub( cString, Chr( 9 ) )                OK
 * CharSub( cString, Space( 3 ) )              OK
 * CharSub( CharAdd( cString, "key" ), "key" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharAdd(), CharXOR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cString := "abc"

   Check( 'CharSub( cString, Chr( 9 ) )                ', CharSub( cString, Chr( 9 ) ), "XYZ" )
   Check( 'CharSub( cString, Space( 3 ) )              ', CharSub( cString, Space( 3 ) ), "ABC" )
   Check( 'CharSub( CharAdd( cString, "key" ), "key" ) ', CharSub( CharAdd( cString, "key" ), "key" ), cString )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
