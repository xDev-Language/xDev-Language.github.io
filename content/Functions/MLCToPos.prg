/*
 * $DOC$
 * $NAME$
 * MLCToPos()
 *
 * $ONELINER$
 * Return the position in a formatted string of a line and a column
 *
 * $SYNTAX$
 * MLCToPos( cText, nWidth, nLine, nCol, [nTabSize], [lWrap] ) --> nPosition
 *
 * $ARGUMENTS$
 * `cText`: the character string or memo field.
 * `nWidth`: the length of a line in characters. It must be at least 5.
 * `nLine`: the number of the line, from 1.
 * `nCol`: the column in the line, from 0.
 * `nTabSize`: the distance of the tab stops. The default is 4.
 * `lWrap`: `.T.` breaks a long line after a space, `.F.` breaks it exactly
 * at `nWidth`. The default is `.T.`.
 *
 * $RETURNS$
 * The position of the character in `cText`, from 1. `Len( cText ) + 1`
 * when the text has fewer lines than `nLine`. 1 when `nWidth` is less than
 * 5 or `nLine` is less than 1.
 *
 * $DESCRIPTION$
 * MLCToPos() divides `cText` into lines in the same way as MemoLine() and
 * returns the position of the character at the given line and column. Use
 * the position with SubStr() and the other string functions. MPosToLC()
 * does the reverse.
 *
 * The line and the column count like those MemoEdit() gives to its user
 * function.
 *
 * $NOTES$
 * The position and the column count UTF-8 characters, not bytes.
 *
 * A column past the end of the line gives a position after the text of the
 * line, at most the first character of the next line.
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
 * MPosToLC(), MLPos(), MemoLine(), MLCount(), MemoEdit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "one two three"

   // with lines of 5 characters the text is "one ", "two " and "three"
   Check( 'Line 1, column 0      ', MLCToPos( cText, 5, 1, 0 ), 1 )
   Check( 'Line 2, column 2      ', MLCToPos( cText, 5, 2, 2 ), 7 )
   Check( 'The text from there   ', SubStr( cText, MLCToPos( cText, 5, 3, 0 ) ), "three" )
   Check( 'A line past the end   ', MLCToPos( cText, 5, 9, 0 ), Len( cText ) + 1 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
