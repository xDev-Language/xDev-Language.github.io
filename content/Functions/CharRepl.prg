/*
 * $DOC$
 * $NAME$
 * CharRepl()
 *
 * $ONELINER$
 * Replace a list of characters with a corresponding list
 *
 * $SYNTAX$
 * CharRepl( cSearch, cString, cReplace, [lOnePass] ) --> cResult
 *
 * $ARGUMENTS$
 * `cSearch`: the characters to replace.
 *
 * `cString`: the string to change.
 *
 * `cReplace`: the new characters, in the same order. When the list is
 * shorter, its last character is used again.
 *
 * `lOnePass`: `.T.` replaces each character only once. The default is `.F.`.
 *
 * $RETURNS$
 * The string with the new characters.
 *
 * $DESCRIPTION$
 * CharRepl() replaces each character of the first list with the one at the
 * same place in the second list. It can change one character, as in
 * `CharRepl( "-", cDate, "." )`, or translate a whole alphabet.
 *
 * Without `lOnePass` the list is worked through from its beginning, so a new
 * character can be replaced again: `"a"` to `"b"` and then `"b"` to `"c"`.
 * With `.T.` this does not happen.
 *
 * $NOTES$
 * An empty `cReplace` changes nothing. CharRem() removes characters.
 *
 * To replace whole words use StrTran().
 *
 * One of the first three arguments that is not a string, or `lOnePass` that
 * is not a logical value, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharRepl( "-", "2026-11-02", "." )   OK
 * CharRepl( "abc", "aabbcc", "xyz" )   OK
 * CharRepl( "abc", "aabbcc", "x" )     OK
 * CharRepl( "ab", "ab", "bc" )         OK
 * CharRepl( "ab", "ab", "bc", .T. )    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharRem(), RangeRepl(), StrTran()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharRepl( "-", "2026-11-02", "." )   ', CharRepl( "-", "2026-11-02", "." ), "2026.11.02" )
   Check( 'CharRepl( "abc", "aabbcc", "xyz" )   ', CharRepl( "abc", "aabbcc", "xyz" ), "xxyyzz" )
   Check( 'CharRepl( "abc", "aabbcc", "x" )     ', CharRepl( "abc", "aabbcc", "x" ), "xxxxxx" )
   Check( 'CharRepl( "ab", "ab", "bc" )         ', CharRepl( "ab", "ab", "bc" ), "cc" )
   Check( 'CharRepl( "ab", "ab", "bc", .T. )    ', CharRepl( "ab", "ab", "bc", .T. ), "bc" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
