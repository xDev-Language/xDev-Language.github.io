/*
 * $DOC$
 * $NAME$
 * FileTime()
 *
 * $ONELINER$
 * Return the change time of a file
 *
 * $SYNTAX$
 * FileTime( cFileName ) --> cFileTime
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * $RETURNS$
 * The time of the last change as `"hh:mm:ss"`. An empty string when the file
 * does not exist.
 *
 * $DESCRIPTION$
 * FileDate() and FileTime() tell when a file was changed. To compare two
 * files join both values: `DToS( FileDate( cFile ) ) + FileTime( cFile )`.
 * The newer file has the greater string.
 *
 * $NOTES$
 * It is the local time of the computer, from 00 to 23 hours.
 *
 * `cFileName` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Len( FileTime( "filetime.txt" ) )        OK
 * SetFDaTi( "filetime.txt", , "12:34:56" ) OK
 * FileTime( "filetime.txt" )               OK
 * FileTime( "no-such-file.txt" )           OK
 * FErase( "filetime.txt" )                 OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ADir(), FileAttr(), FileDate(), SetFDaTi()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lText := MemoWrit( "filetime.txt", "xDev", .F. )

   Check( 'Len( FileTime( "filetime.txt" ) )        ', Len( FileTime( "filetime.txt" ) ), 8 )
   Check( 'SetFDaTi( "filetime.txt", , "12:34:56" ) ', SetFDaTi( "filetime.txt", , "12:34:56" ), .T. )
   Check( 'FileTime( "filetime.txt" )               ', FileTime( "filetime.txt" ), "12:34:56" )
   Check( 'FileTime( "no-such-file.txt" )           ', FileTime( "no-such-file.txt" ), "" )
   Check( 'FErase( "filetime.txt" )                 ', FErase( "filetime.txt" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
