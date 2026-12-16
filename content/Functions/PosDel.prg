/*
 * $DOC$
 * $NAME$
 * PosDel()
 *
 * $ONELINER$
 * Delete character(s) at a specified position in a string
 *
 * $SYNTAX$
 * PosDel( cString, [nPos], [nCount] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `nPos`: the position of the first character to delete. Without it the last
 * characters are deleted.
 *
 * `nCount`: how many characters to delete, 1 by default.
 *
 * $RETURNS$
 * The string without these characters.
 *
 * $DESCRIPTION$
 * PosDel() cuts a piece out of a string. Without a position it cuts the end
 * off: `PosDel( "report.txt", , 4 )` is `"report"`.
 *
 * $NOTES$
 * The numbers count characters, not bytes. A position outside the string
 * changes nothing.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosDel( "Parameter", 3, 2 ) OK
 * PosDel( "Parameter", , 2 )  OK
 * PosDel( "report.txt", , 4 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * PosIns(), PosRepl(), Stuff()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'PosDel( "Parameter", 3, 2 ) ', PosDel( "Parameter", 3, 2 ), "Pameter" )
   Check( 'PosDel( "Parameter", , 2 )  ', PosDel( "Parameter", , 2 ), "Paramet" )
   Check( 'PosDel( "report.txt", , 4 ) ', PosDel( "report.txt", , 4 ), "report" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
