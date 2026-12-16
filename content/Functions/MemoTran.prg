/*
 * $DOC$
 * $NAME$
 * MemoTran()
 *
 * $ONELINER$
 * Replace carriage return/linefeeds in character strings
 *
 * $SYNTAX$
 * MemoTran( cString, [cReplaceHardCR], [cReplaceSoftCR] ) --> cNewString
 *
 * $ARGUMENTS$
 * `cString`: the character string or memo field to convert.
 * `cReplaceHardCR`: the character put in place of a hard carriage return
 * and a line feed. The default is a semicolon.
 * `cReplaceSoftCR`: the character put in place of a soft carriage return
 * and a line feed. The default is a space.
 *
 * $RETURNS$
 * A copy of `cString` with the line ends replaced.
 *
 * $DESCRIPTION$
 * MemoTran() turns a text of many lines into one line. A paragraph ends
 * with a hard carriage return and a line feed, `Chr( 13 ) + Chr( 10 )`. A
 * line wrapped by MemoEdit() ends with a soft carriage return and a line
 * feed, `Chr( 141 ) + Chr( 10 )`. Each pair becomes one character.
 *
 * $NOTES$
 * Only the first character of `cReplaceHardCR` and `cReplaceSoftCR` is
 * used. It can be any UTF-8 character. An empty string puts `Chr( 0 )`
 * into the result.
 *
 * A carriage return or a line feed without the other one stays unchanged.
 *
 * MemoEdit() keeps the space before a wrapped line end. With the default
 * `cReplaceSoftCR` two spaces then stand between the words.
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
 * HardCR(), MemoEdit(), MemoLine(), MLCount()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cHard := Chr( 13 ) + Chr( 10 )
   LOCAL cSoft := Chr( 141 ) + Chr( 10 )
   LOCAL cText := "one" + cSoft + "two" + cHard + "three"

   Check( 'Default characters  ', MemoTran( cText ), "one two;three" )
   Check( 'Own characters      ', MemoTran( cText, "|", "-" ), "one-two|three" )
   Check( 'A UTF-8 character   ', MemoTran( cText, "→" ), "one two→three" )
   Check( 'A line feed stays   ', MemoTran( "a" + Chr( 10 ) + "b" ), "a" + Chr( 10 ) + "b" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
