/*
 * $DOC$
 * $NAME$
 * MLPos()
 *
 * $ONELINER$
 * Determine the position of a line in a character string or memo field
 *
 * $SYNTAX$
 * MLPos( cString, nLineLength, nLine, [nTabSize], [lWrap] ) --> nPosition
 *
 * $ARGUMENTS$
 * `cString`: the character string or memo field.
 * `nLineLength`: the length of a line in characters.
 * `nLine`: the number of the line, from 1.
 * `nTabSize`: the distance of the tab stops. The default is 4.
 * `lWrap`: `.T.` breaks a long line after a space, `.F.` breaks it exactly
 * at `nLineLength`. The default is `.T.`.
 *
 * $RETURNS$
 * The position of the first character of the line in `cString`, from 1. 0
 * when `nLineLength` or `nLine` is less than 1.
 *
 * $DESCRIPTION$
 * MLPos() divides `cString` into lines in the same way as MemoLine() and
 * returns the position where a line begins. Use the position with SubStr()
 * to take the text from that line on.
 *
 * $NOTES$
 * The position counts UTF-8 characters, not bytes.
 *
 * When `nLine` is greater than the number of lines, the result is the
 * length of `cString`. Compare `nLine` with MLCount() to know that the
 * line exists.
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
 * MLCToPos(), MPosToLC(), MemoLine(), MLCount()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "one two three"

   // with lines of 5 characters the text is "one ", "two " and "three"
   Check( 'Line 1                ', MLPos( cText, 5, 1 ), 1 )
   Check( 'Line 3                ', MLPos( cText, 5, 3 ), 9 )
   Check( 'The text from line 2  ', SubStr( cText, MLPos( cText, 5, 2 ) ), "two three" )
   Check( 'A line past the end   ', MLPos( cText, 5, 9 ), Len( cText ) )
   Check( 'Line 0                ', MLPos( cText, 5, 0 ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
