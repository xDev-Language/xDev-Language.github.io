/*
 * $DOC$
 * $NAME$
 * HardCR()
 *
 * $ONELINER$
 * Replace all soft carriage returns in a character string with hard carriage returns
 *
 * $SYNTAX$
 * HardCR( cString ) --> cConvertedString
 *
 * $ARGUMENTS$
 * `cString`: the character string or memo field to convert.
 *
 * $RETURNS$
 * A copy of `cString` in which every soft carriage return before a line
 * feed is a hard carriage return.
 *
 * $DESCRIPTION$
 * MemoEdit() ends a line it wrapped with a soft carriage return and a line
 * feed, `Chr( 141 ) + Chr( 10 )`. HardCR() replaces each such pair with
 * `Chr( 13 ) + Chr( 10 )`. After that QOut() and the other output functions
 * break the lines where the editor broke them.
 *
 * $NOTES$
 * A `Chr( 141 )` without a line feed after it stays unchanged.
 *
 * The result has the same number of characters as `cString`. In UTF-8
 * `Chr( 141 )` takes two bytes and `Chr( 13 )` one, so the result is one
 * byte shorter for each replaced pair.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * MemoEdit(), MemoTran(), MemoLine(), MLCount()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cHard := Chr( 13 ) + Chr( 10 )
   LOCAL cSoft := Chr( 141 ) + Chr( 10 )
   LOCAL cText := "one " + cSoft + "two" + cHard + "three"

   Check( 'Soft becomes hard         ', HardCR( cText ), "one " + cHard + "two" + cHard + "three" )
   Check( 'Same number of characters ', Len( HardCR( cText ) ), Len( cText ) )
   Check( 'Chr( 141 ) alone stays    ', HardCR( "a" + Chr( 141 ) + "b" ), "a" + Chr( 141 ) + "b" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
