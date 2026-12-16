/*
 * $DOC$
 * $NAME$
 * FileAppend()
 *
 * $ONELINER$
 * Append the contents of one file to another
 *
 * $SYNTAX$
 * FileAppend( cSourceFile, cTargetFile ) --> nBytesAdded
 *
 * $ARGUMENTS$
 * `cSourceFile`: the file to read.
 *
 * `cTargetFile`: the file to add to. It is created when it does not exist.
 *
 * $RETURNS$
 * The number of bytes added. 0 on an error or when the first file is empty.
 *
 * $DESCRIPTION$
 * FileAppend() adds the content of one file at the end of another one. The
 * first file does not change. Several files can be joined into one this way.
 *
 * $NOTES$
 * The whole first file is read into memory.
 *
 * FError() has the error code.
 *
 * `cSourceFile` or `cTargetFile` that is not a string raises an argument
 * error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * FileAppend( "second.txt", "first.txt" )        OK
 * FileStr( "first.txt" )                         OK
 * FileAppend( "no-such-file.txt", "first.txt" )  OK
 * FErase( "first.txt" ) + FErase( "second.txt" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * FileCopy(), FileStr(), StrFile()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lFirst  := MemoWrit( "first.txt", "Hello ", .F. )
   LOCAL lSecond := MemoWrit( "second.txt", "World", .F. )

   Check( 'FileAppend( "second.txt", "first.txt" )        ', FileAppend( "second.txt", "first.txt" ), 5 )
   Check( 'FileStr( "first.txt" )                         ', FileStr( "first.txt" ), "Hello World" )
   Check( 'FileAppend( "no-such-file.txt", "first.txt" )  ', FileAppend( "no-such-file.txt", "first.txt" ), 0 )
   Check( 'FErase( "first.txt" ) + FErase( "second.txt" ) ', FErase( "first.txt" ) + FErase( "second.txt" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
