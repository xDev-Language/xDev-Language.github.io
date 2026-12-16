/*
 * $DOC$
 * $NAME$
 * PosRepl()
 *
 * $ONELINER$
 * Replace characters in a string beginning at a specified position
 *
 * $SYNTAX$
 * PosRepl( cString, cReplace, [nPos] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change. Given with `@`, it also gets the result.
 *
 * `cReplace`: the new characters.
 *
 * `nPos`: the position of the first character to replace. Without it the end
 * of the string is replaced.
 *
 * $RETURNS$
 * The string with the new characters.
 *
 * $DESCRIPTION$
 * PosRepl() writes as many characters over the string as `cReplace` has.
 * When they go past the end, the string gets longer.
 *
 * PosIns() moves the old characters to the right instead. Stuff() can
 * replace a piece with a longer or a shorter one.
 *
 * $NOTES$
 * The position counts characters, not bytes. The length of the string plus 1
 * adds at the end. A position farther away changes nothing.
 *
 * `cString` or `cReplace` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PosRepl( "ABCDEFG", "XXX", 3 ) OK
 * PosRepl( "ABCDEFG", "XXX" )    OK
 * PosRepl( "ABCDEF", "123", 5 )  OK
 * PosRepl( "ABCDEF", "123", 6 )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * PosChar(), PosDel(), PosIns(), Stuff()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'PosRepl( "ABCDEFG", "XXX", 3 ) ', PosRepl( "ABCDEFG", "XXX", 3 ), "ABXXXFG" )
   Check( 'PosRepl( "ABCDEFG", "XXX" )    ', PosRepl( "ABCDEFG", "XXX" ), "ABCDXXX" )
   Check( 'PosRepl( "ABCDEF", "123", 5 )  ', PosRepl( "ABCDEF", "123", 5 ), "ABCD123" )
   Check( 'PosRepl( "ABCDEF", "123", 6 )  ', PosRepl( "ABCDEF", "123", 6 ), "ABCDE123" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
