/*
 * $DOC$
 * $NAME$
 * AfterAtNum()
 *
 * $ONELINER$
 * Return the portion of a string after the nth occurrence of a substring
 *
 * $SYNTAX$
 * AfterAtNum( cSearch, cString, [nOccurrence], [nIgnore] ) --> cRest
 *
 * $ARGUMENTS$
 * `cSearch`: the text to find.
 *
 * `cString`: the string to search.
 *
 * `nOccurrence`: which occurrence to find. Without it the last one.
 *
 * `nIgnore`: how many characters at the beginning to pass over, 0 by
 * default.
 *
 * $RETURNS$
 * The part of the string after the text. An empty string when the text is
 * not found or stands at the end.
 *
 * $DESCRIPTION$
 * AfterAtNum() cuts a string at a mark. Without `nOccurrence` it takes the
 * last mark, so `AfterAtNum( ".", cFile )` is the extension of a file. With
 * 1 it takes the first one.
 *
 * BeforAtNum() gives the part before the text.
 *
 * $NOTES$
 * `cSearch` or `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * AfterAtNum( ".", "archive.tar.gz" )    OK
 * AfterAtNum( ".", "archive.tar.gz", 1 ) OK
 * AfterAtNum( "@", "anna@example.com" )  OK
 * AfterAtNum( "/", "archive.tar.gz" )    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AtNum(), BeforAtNum()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'AfterAtNum( ".", "archive.tar.gz" )    ', AfterAtNum( ".", "archive.tar.gz" ), "gz" )
   Check( 'AfterAtNum( ".", "archive.tar.gz", 1 ) ', AfterAtNum( ".", "archive.tar.gz", 1 ), "tar.gz" )
   Check( 'AfterAtNum( "@", "anna@example.com" )  ', AfterAtNum( "@", "anna@example.com" ), "example.com" )
   Check( 'AfterAtNum( "/", "archive.tar.gz" )    ', AfterAtNum( "/", "archive.tar.gz" ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
