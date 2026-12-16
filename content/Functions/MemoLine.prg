/*
 * $DOC$
 * $NAME$
 * MemoLine()
 *
 * $ONELINER$
 * Extract a line of text from a character string or memo field
 *
 * $SYNTAX$
 * MemoLine( cString, [nLineLength], [nLineNumber], [nTabSize], [lWrap] ) --> cLine
 *
 * $ARGUMENTS$
 * `cString`: the character string or memo field to read.
 * `nLineLength`: the length of a line in characters. The default is 79.
 * `nLineNumber`: the number of the line, from 1. The default is 1.
 * `nTabSize`: the distance of the tab stops. The default is 4.
 * `lWrap`: `.T.` breaks a long line after a space, `.F.` breaks it exactly
 * at `nLineLength`. The default is `.T.`.
 *
 * $RETURNS$
 * The line, filled with spaces to `nLineLength` characters.
 *
 * $DESCRIPTION$
 * MemoLine() divides `cString` into lines and returns one of them. A line
 * ends at a line feed, at a carriage return and a line feed, or where the
 * text reaches `nLineLength`. With word wrap a word that does not fit goes
 * to the next line. A word longer than the line is cut.
 *
 * MLCount() with the same line length, tab size and wrapping gives the
 * number of lines, so a loop from 1 to MLCount() reads the whole text.
 *
 * $NOTES$
 * The length counts UTF-8 characters, not bytes.
 *
 * A tab becomes spaces up to the next tab stop. A tab size not smaller
 * than the line length is reduced to the line length less one.
 *
 * A soft carriage return and a line feed, `Chr( 141 ) + Chr( 10 )`, do not
 * go to the result. With word wrap they are skipped and the text is
 * wrapped again. Without word wrap they end the line.
 *
 * The result is an empty string when `nLineLength` or `nLineNumber` is
 * less than 1, and when `nLineNumber` is greater than the number of lines
 * MLCount() gives. So every line of an empty `cString` is an empty string.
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
 * MLCount(), MemoTran(), HardCR(), MemoEdit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "one two three"
   LOCAL cSoft := Chr( 141 ) + Chr( 10 )
   LOCAL i

   Check( 'Line 1, word wrap    ', MemoLine( cText, 5, 1 ), "one  " )
   Check( 'Line 3, word wrap    ', MemoLine( cText, 5, 3 ), "three" )
   Check( 'Line 1, no word wrap ', MemoLine( cText, 5, 1, 4, .F. ), "one t" )
   Check( 'Soft carriage return ', MemoLine( "one " + cSoft + "two", 10, 1 ), "one two   " )

   // all the lines of a text
   FOR i := 1 TO MLCount( cText, 5 )
      QOut( MemoLine( cText, 5, i ) )
   NEXT

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
