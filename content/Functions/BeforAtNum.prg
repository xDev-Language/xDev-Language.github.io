/*
 * $DOC$
 * $NAME$
 * BeforAtNum()
 *
 * $ONELINER$
 * Extract the part of a string before the last occurrence of a search string
 *
 * $SYNTAX$
 * BeforAtNum( cSearch, cString, [nCount], [nSkipChars] ) --> cResult
 *
 * $ARGUMENTS$
 * `cSearch`: the text to find.
 *
 * `cString`: the string to search.
 *
 * `nCount`: which occurrence to find. Without it the last one.
 *
 * `nSkipChars`: how many characters at the beginning to pass over, 0 by
 * default.
 *
 * $RETURNS$
 * The part of the string before the text. An empty string when the text is
 * not found or stands at the beginning.
 *
 * $DESCRIPTION$
 * BeforAtNum() cuts a string at a mark. Without `nCount` it takes the last
 * mark, so `BeforAtNum( "\", cPath )` is the folder of a file. With 1 it
 * takes the first one.
 *
 * AfterAtNum() gives the part after the text.
 *
 * $NOTES$
 * `cSearch` or `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * BeforAtNum( "\", cPath )                 OK
 * BeforAtNum( ".", "archive.tar.gz" )      OK
 * BeforAtNum( ".", "archive.tar.gz", 1 )   OK
 * BeforAtNum( "/", "archive.tar.gz" )      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AfterAtNum(), AtNum()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cPath := "C:\xDev\tests\BeforAtNum.prg"

   Check( 'BeforAtNum( "\", cPath )                 ', BeforAtNum( "\", cPath ), "C:\xDev\tests" )
   Check( 'BeforAtNum( ".", "archive.tar.gz" )      ', BeforAtNum( ".", "archive.tar.gz" ), "archive.tar" )
   Check( 'BeforAtNum( ".", "archive.tar.gz", 1 )   ', BeforAtNum( ".", "archive.tar.gz", 1 ), "archive" )
   Check( 'BeforAtNum( "/", "archive.tar.gz" )      ', BeforAtNum( "/", "archive.tar.gz" ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
