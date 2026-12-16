/*
 * $DOC$
 * $NAME$
 * StrFile()
 *
 * $ONELINER$
 * Write a string to a file starting at a specified position
 *
 * $SYNTAX$
 * StrFile( cString, cFileName, [lUseExisting], [nOffset], [lTruncate] ) --> nBytesWritten
 *
 * $ARGUMENTS$
 * `cString`: the text or the bytes to write.
 *
 * `cFileName`: the name of the file, with a path when needed.
 *
 * `lUseExisting`: `.T.` writes into the file that is already there. The
 * default `.F.` creates the file anew.
 *
 * `nOffset`: how many bytes from the beginning to write at. By default at the
 * end of the file.
 *
 * `lTruncate`: `.T.` cuts the file right after the written text. The default
 * is `.F.`.
 *
 * $RETURNS$
 * The number of bytes written. 0 on an error.
 *
 * $DESCRIPTION$
 * StrFile() writes to a file with one call, without FOpen() and FClose().
 * With `lUseExisting` it adds lines to a log:
 * `StrFile( cLine + Eol(), "program.log", .T. )`.
 *
 * FileStr() reads.
 *
 * $NOTES$
 * Without `lUseExisting` the old content of the file is lost.
 *
 * The numbers count bytes, not characters.
 *
 * `cString` or `cFileName` that is not a string, or `nOffset` less than 0,
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * StrFile( Replicate( "X", 20 ), "strfile.txt" )  OK
 * StrFile( "AAAAA", "strfile.txt", .T., 10 )      OK
 * FileStr( "strfile.txt" )                        OK
 * StrFile( "AAAAA", "strfile.txt", .T., 10, .T. ) OK
 * FileStr( "strfile.txt" )                        OK
 * StrFile( "ABC", "strfile.txt", .T. )            OK
 * FileStr( "strfile.txt" )                        OK
 * FErase( "strfile.txt" )                         OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Eol(), FileAppend(), FileStr(), MemoWrit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'StrFile( Replicate( "X", 20 ), "strfile.txt" )  ', StrFile( Replicate( "X", 20 ), "strfile.txt" ), 20 )
   Check( 'StrFile( "AAAAA", "strfile.txt", .T., 10 )      ', StrFile( "AAAAA", "strfile.txt", .T., 10 ), 5 )
   Check( 'FileStr( "strfile.txt" )                        ', FileStr( "strfile.txt" ), "XXXXXXXXXXAAAAAXXXXX" )
   Check( 'StrFile( "AAAAA", "strfile.txt", .T., 10, .T. ) ', StrFile( "AAAAA", "strfile.txt", .T., 10, .T. ), 5 )
   Check( 'FileStr( "strfile.txt" )                        ', FileStr( "strfile.txt" ), "XXXXXXXXXXAAAAA" )
   Check( 'StrFile( "ABC", "strfile.txt", .T. )            ', StrFile( "ABC", "strfile.txt", .T. ), 3 )
   Check( 'FileStr( "strfile.txt" )                        ', FileStr( "strfile.txt" ), "XXXXXXXXXXAAAAAABC" )
   Check( 'FErase( "strfile.txt" )                         ', FErase( "strfile.txt" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
