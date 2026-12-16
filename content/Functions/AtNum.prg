/*
 * $DOC$
 * $NAME$
 * AtNum()
 *
 * $ONELINER$
 * Search multiple occurrences of a substring within a string
 *
 * $SYNTAX$
 * AtNum( cSearch, cString, [nCount], [nSkipChars] ) --> nPos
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
 * The position where the text begins, counted from the beginning of the
 * string. 0 when it is not found.
 *
 * $DESCRIPTION$
 * At() finds the first occurrence and AtNum() any of them. Without `nCount`
 * it finds the last one, for example the last `\` of a path, after which the
 * file name begins.
 *
 * AfterAtNum() and BeforAtNum() give the text after and before it at once.
 *
 * $NOTES$
 * The search goes on after the text that was found, so occurrences do not
 * overlap.
 *
 * The position counts characters, not bytes.
 *
 * `cSearch` or `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * AtNum( "\", cPath )                      OK
 * SubStr( cPath, AtNum( "\", cPath ) + 1 ) OK
 * AtNum( "bc", "abcdeabc", 1 )             OK
 * AtNum( "bc", "abcdeabc", 1, 3 )          OK
 * AtNum( "aa", "aaa" )                     OK
 * AtNum( "/", cPath )                      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AfterAtNum(), At(), BeforAtNum(), NumAt(), RAt()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cPath := "C:\xDev\tests\AtNum.prg"

   Check( 'AtNum( "\", cPath )                      ', AtNum( "\", cPath ), 14 )
   Check( 'SubStr( cPath, AtNum( "\", cPath ) + 1 ) ', SubStr( cPath, AtNum( "\", cPath ) + 1 ), "AtNum.prg" )
   Check( 'AtNum( "bc", "abcdeabc", 1 )             ', AtNum( "bc", "abcdeabc", 1 ), 2 )
   Check( 'AtNum( "bc", "abcdeabc", 1, 3 )          ', AtNum( "bc", "abcdeabc", 1, 3 ), 7 )
   Check( 'AtNum( "aa", "aaa" )                     ', AtNum( "aa", "aaa" ), 1 )
   Check( 'AtNum( "/", cPath )                      ', AtNum( "/", cPath ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
