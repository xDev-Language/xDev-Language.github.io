/*
 * $DOC$
 * $NAME$
 * PosIns()
 *
 * $ONELINER$
 * Insert character(s) at a specified position in a string
 *
 * $SYNTAX$
 * PosIns( cString, cInsert, [nPos] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change.
 *
 * `cInsert`: the characters to insert.
 *
 * `nPos`: the new characters go in front of the character at this position.
 * By default in front of the last one.
 *
 * $RETURNS$
 * The longer string.
 *
 * $DESCRIPTION$
 * PosIns() moves the rest of the string to the right. PosRepl() writes over
 * it instead.
 *
 * To make several inserts, begin with the last one. Then the earlier
 * positions stay the same, as in the example with the date.
 *
 * $NOTES$
 * The position counts characters, not bytes. The length of the string plus 1
 * adds at the end. A position farther away changes nothing.
 *
 * `cString` or `cInsert` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosIns( "abcdefgh", "123", 2 )               OK
 * PosIns( "abcdefgh", "123", 8 )               OK
 * PosIns( "abcdefgh", "123", 10 )              OK
 * PosIns( PosIns( cDate, "-", 7 ), "-", 5 )    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * PosDel(), PosRepl(), Stuff()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cDate := "20261102"

   Check( 'PosIns( "abcdefgh", "123", 2 )               ', PosIns( "abcdefgh", "123", 2 ), "a123bcdefgh" )
   Check( 'PosIns( "abcdefgh", "123", 8 )               ', PosIns( "abcdefgh", "123", 8 ), "abcdefg123h" )
   Check( 'PosIns( "abcdefgh", "123", 10 )              ', PosIns( "abcdefgh", "123", 10 ), "abcdefgh" )
   Check( 'PosIns( PosIns( cDate, "-", 7 ), "-", 5 )    ', PosIns( PosIns( cDate, "-", 7 ), "-", 5 ), "2026-11-02" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
