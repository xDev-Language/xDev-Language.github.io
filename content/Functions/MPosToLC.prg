/*
 * $DOC$
 * $NAME$
 * MPosToLC()
 *
 * $ONELINER$
 * Return the line and the column of a position in a formatted string
 *
 * $SYNTAX$
 * MPosToLC( cText, nWidth, nPos, [nTabSize], [lWrap] ) --> aLineColumn
 *
 * $ARGUMENTS$
 * `cText`: the character string or memo field.
 * `nWidth`: the length of a line in characters.
 * `nPos`: the position of a character in `cText`, from 1.
 * `nTabSize`: the distance of the tab stops. The default is 4.
 * `lWrap`: `.T.` breaks a long line after a space, `.F.` breaks it exactly
 * at `nWidth`. The default is `.T.`.
 *
 * $RETURNS$
 * An array of two numbers: the line, from 1, and the column, from 0.
 * `{ 0, 0 }` when `nWidth` is less than 1, `nPos` is less than 1 or `nPos`
 * is more than one past the end of `cText`.
 *
 * $DESCRIPTION$
 * MPosToLC() divides `cText` into lines in the same way as MemoLine() and
 * tells in which line and column the character at `nPos` stands. It is
 * the reverse of MLCToPos(). Give it the same line length, tab size and
 * wrapping as the other memo functions.
 *
 * $NOTES$
 * The position and the column count UTF-8 characters, not bytes.
 *
 * A tab takes the columns up to the next tab stop.
 *
 * A soft carriage return and a line feed, `Chr( 141 ) + Chr( 10 )`, take
 * no column. Both positions of the pair give the same column.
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
 * MLCToPos(), MLPos(), MemoLine(), MLCount(), MemoEdit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "one two three"
   LOCAL aPlace

   // with lines of 5 characters the text is "one ", "two " and "three"
   aPlace := MPosToLC( cText, 5, 1 )
   Check( 'Position 1: line    ', aPlace[ 1 ], 1 )
   Check( 'Position 1: column  ', aPlace[ 2 ], 0 )

   aPlace := MPosToLC( cText, 5, 7 )
   Check( 'Position 7: line    ', aPlace[ 1 ], 2 )
   Check( 'Position 7: column  ', aPlace[ 2 ], 2 )

   aPlace := MPosToLC( cText, 5, 0 )
   Check( 'Position 0: line    ', aPlace[ 1 ], 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
