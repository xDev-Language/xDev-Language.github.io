/*
 * $DOC$
 * $NAME$
 * MLCount()
 *
 * $ONELINER$
 * Count the number of lines in a character string or memo field
 *
 * $SYNTAX$
 * MLCount( cString, [nLineLength], [nTabSize], [lWrap] ) --> nLines
 *
 * $ARGUMENTS$
 * `cString`: the character string or memo field to count.
 * `nLineLength`: the length of a line in characters. The default is 79.
 * `nTabSize`: the distance of the tab stops. The default is 4.
 * `lWrap`: `.T.` breaks a long line after a space, `.F.` breaks it exactly
 * at `nLineLength`. The default is `.T.`.
 *
 * $RETURNS$
 * The number of lines. 0 for an empty string or when `nLineLength` is less
 * than 1.
 *
 * $DESCRIPTION$
 * MLCount() divides `cString` into lines in the same way as MemoLine() and
 * returns their number. Use it as the end of a loop that reads the lines
 * with MemoLine(). Give both functions the same line length, tab size and
 * wrapping.
 *
 * $NOTES$
 * The length counts UTF-8 characters, not bytes.
 *
 * A line end at the end of the text does not start another line.
 *
 * A soft carriage return and a line feed, `Chr( 141 ) + Chr( 10 )`, are
 * skipped with word wrap, because the text is wrapped again. Without word
 * wrap they end a line.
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
 * MemoLine(), MemoTran(), HardCR(), MemoEdit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cHard := Chr( 13 ) + Chr( 10 )
   LOCAL cSoft := Chr( 141 ) + Chr( 10 )

   Check( 'Word wrap               ', MLCount( "one two three", 5 ), 3 )
   Check( 'Two paragraphs          ', MLCount( "one" + cHard + "two" ), 2 )
   Check( 'Line end at the end     ', MLCount( "one" + cHard ), 1 )
   Check( 'Empty string            ', MLCount( "" ), 0 )
   Check( 'Soft CR, word wrap      ', MLCount( "one " + cSoft + "two", 10 ), 1 )
   Check( 'Soft CR, no word wrap   ', MLCount( "one " + cSoft + "two", 10, 4, .F. ), 2 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
