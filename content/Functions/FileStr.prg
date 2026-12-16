/*
 * $DOC$
 * $NAME$
 * FileStr()
 *
 * $ONELINER$
 * Read a string from a file beginning at a specified offset
 *
 * $SYNTAX$
 * FileStr( cFileName, [nBytes], [nStart], [lCtrl_Z] ) --> cString
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * `nBytes`: how many bytes to read. By default all to the end of the file.
 *
 * `nStart`: how many bytes to pass over at the beginning, 0 by default.
 *
 * `lCtrl_Z`: `.T.` stops at the first `Chr( 26 )`, the old mark of the end of
 * a text. The default is `.F.`.
 *
 * $RETURNS$
 * The content of the file. An empty string when the file cannot be read.
 *
 * $DESCRIPTION$
 * FileStr() reads a file or a part of it with one call, without FOpen() and
 * FClose(). StrFile() writes.
 *
 * $NOTES$
 * The numbers count bytes, not characters. A part of a UTF-8 text can begin
 * or end inside a Polish letter.
 *
 * `nBytes` and `nStart` can be left out: `FileStr( cFileName, .T. )`.
 *
 * `cFileName` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * FileStr( "filestr.txt" )                           OK
 * FileStr( "filestr.txt", 4, 2 )                     OK
 * FileStr( "filestr2.txt", .T. )                     OK
 * FileStr( "no-such-file.txt" )                      OK
 * FErase( "filestr.txt" ) + FErase( "filestr2.txt" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * FileAppend(), MemoRead(), StrFile()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lText := MemoWrit( "filestr.txt", "ABCDEFGHIJ", .F. )
   LOCAL lEof  := MemoWrit( "filestr2.txt", "abc" + Chr( 26 ) + "def", .F. )

   Check( 'FileStr( "filestr.txt" )                           ', FileStr( "filestr.txt" ), "ABCDEFGHIJ" )
   Check( 'FileStr( "filestr.txt", 4, 2 )                     ', FileStr( "filestr.txt", 4, 2 ), "CDEF" )
   Check( 'FileStr( "filestr2.txt", .T. )                     ', FileStr( "filestr2.txt", .T. ), "abc" )
   Check( 'FileStr( "no-such-file.txt" )                      ', FileStr( "no-such-file.txt" ), "" )
   Check( 'FErase( "filestr.txt" ) + FErase( "filestr2.txt" ) ', FErase( "filestr.txt" ) + FErase( "filestr2.txt" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
