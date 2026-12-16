/*
 * $DOC$
 * $NAME$
 * ValPos()
 *
 * $ONELINER$
 * Return the numeric value of a digit at a specified position in a string
 *
 * $SYNTAX$
 * ValPos( cString, [nPos] ) --> nValue
 *
 * $ARGUMENTS$
 * `cString`: the string to read.
 *
 * `nPos`: the position of the digit. By default the last character.
 *
 * $RETURNS$
 * The value of the digit, from 0 to 9. 0 when there is no digit at this
 * position.
 *
 * $DESCRIPTION$
 * ValPos() reads one digit as a number. It is handy for a check digit, where
 * each digit of a number is multiplied by its own weight.
 *
 * $NOTES$
 * The digit 0 and a missing digit give the same result.
 *
 * The position counts characters, not bytes.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ValPos( "AX4B", 3 ) OK
 * ValPos( "2024" )    OK
 * ValPos( "AX4B", 1 ) OK
 * ValPos( "AX4B", 9 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AscPos(), Val()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'ValPos( "AX4B", 3 ) ', ValPos( "AX4B", 3 ), 4 )
   Check( 'ValPos( "2024" )    ', ValPos( "2024" ), 4 )
   Check( 'ValPos( "AX4B", 1 ) ', ValPos( "AX4B", 1 ), 0 )
   Check( 'ValPos( "AX4B", 9 ) ', ValPos( "AX4B", 9 ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
