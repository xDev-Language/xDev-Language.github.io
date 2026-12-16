/*
 * $DOC$
 * $NAME$
 * MD5File()
 *
 * $ONELINER$
 * Calculate a message digest for a file using the MD5 algorithm
 *
 * $SYNTAX$
 * MD5File( cFileName ) --> cMD5
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * $RETURNS$
 * The digest, 32 hexadecimal digits in lower case. An empty string when the
 * file cannot be opened.
 *
 * $DESCRIPTION$
 * MD5File() gives the same result as MD5() with the content of the file. It
 * reads the file in pieces, so a large file does not fill the memory.
 *
 * Two files with the same digest have the same content. This is how a copy
 * or a downloaded file is checked.
 *
 * $NOTES$
 * MD5 is old and can be broken. It finds damage, but it does not protect
 * from a file changed on purpose.
 *
 * `cFileName` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * lWritten                                 OK
 * MD5File( "md5file.txt" )                 OK
 * MD5File( "md5file.txt" ) == MD5( "abc" ) OK
 * MD5File( "no-such-file.txt" )            OK
 * FErase( "md5file.txt" )                  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * FileStr(), MD5()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lWritten := MemoWrit( "md5file.txt", "abc", .F. )

   Check( 'lWritten                                 ', lWritten, .T. )
   Check( 'MD5File( "md5file.txt" )                 ', MD5File( "md5file.txt" ), "900150983cd24fb0d6963f7d28e17f72" )
   Check( 'MD5File( "md5file.txt" ) == MD5( "abc" ) ', MD5File( "md5file.txt" ) == MD5( "abc" ), .T. )
   Check( 'MD5File( "no-such-file.txt" )            ', MD5File( "no-such-file.txt" ), "" )
   Check( 'FErase( "md5file.txt" )                  ', FErase( "md5file.txt" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
