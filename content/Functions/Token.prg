/*
 * $DOC$
 * $NAME$
 * Token()
 *
 * $ONELINER$
 * Retrieve the n-th token from a string
 *
 * $SYNTAX$
 * Token( cString, [cDelimiter], [nTokenPos], [nSkipWidth], [@cPreTokenSep], [@cPostTokenSep] ) --> cToken
 *
 * $ARGUMENTS$
 * `cString`: the string to split.
 *
 * `cDelimiter`: the characters that end a token. The default is the space,
 * the tab, the line end, the punctuation marks and `/\<>()^#&%+-*`.
 *
 * `nTokenPos`: which token to get. Without it the last one.
 *
 * `nSkipWidth`: how many delimiters in a row count as one. The default 0
 * means any number.
 *
 * `cPreTokenSep`: a variable given with `@`. It gets the delimiter in front
 * of the token.
 *
 * `cPostTokenSep`: a variable given with `@`. It gets the delimiter behind
 * the token.
 *
 * $RETURNS$
 * The token. An empty string when there is no such token.
 *
 * $DESCRIPTION$
 * A token is a piece of text between delimiters, usually a word. NumToken()
 * counts the tokens and Token() reads one of them.
 *
 * For a list where a field can be empty give `nSkipWidth` 1. Then the third
 * token of `"one,two,,four"` is empty and the fourth one is `"four"`.
 *
 * To read a long text word by word use TokenInit() and TokenNext(). They
 * split the text only once.
 *
 * $NOTES$
 * Each character of `cDelimiter` is a delimiter. Only ASCII characters work.
 *
 * The delimiters can be left out: `Token( cString, 1 )`.
 *
 * TokenSep() gives the delimiters of the last token too.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Token( "xBase" )                                    OK
 * Token( " ,   xBase . " )                            OK
 * Token( "xBase COMPILER!" )                          OK
 * Token( "xBase COMPILER!", 1 )                       OK
 * Token( "This is a test.", 3 )                       OK
 * Token( "This is a test.", 5 )                       OK
 * Token( cString, ",", 3, 1 )                         OK
 * Token( cString, ",", 4, 1 )                         OK
 * Token( "32+45*70", "+/-*", 2, , @cBefore, @cAfter ) OK
 * cBefore                                             OK
 * cAfter                                              OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AtToken(), NumToken(), TokenInit(), TokenSep()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cString := "one,two,,four"
   LOCAL cBefore := ""
   LOCAL cAfter  := ""

   Check( 'Token( "xBase" )                                    ', Token( "xBase" ), "xBase" )
   Check( 'Token( " ,   xBase . " )                            ', Token( " ,   xBase . " ), "xBase" )
   Check( 'Token( "xBase COMPILER!" )                          ', Token( "xBase COMPILER!" ), "COMPILER" )
   Check( 'Token( "xBase COMPILER!", 1 )                       ', Token( "xBase COMPILER!", 1 ), "xBase" )
   Check( 'Token( "This is a test.", 3 )                       ', Token( "This is a test.", 3 ), "a" )
   Check( 'Token( "This is a test.", 5 )                       ', Token( "This is a test.", 5 ), "" )
   Check( 'Token( cString, ",", 3, 1 )                         ', Token( cString, ",", 3, 1 ), "" )
   Check( 'Token( cString, ",", 4, 1 )                         ', Token( cString, ",", 4, 1 ), "four" )
   Check( 'Token( "32+45*70", "+/-*", 2, , @cBefore, @cAfter ) ', Token( "32+45*70", "+/-*", 2, , @cBefore, @cAfter ), "45" )
   Check( 'cBefore                                             ', cBefore, "+" )
   Check( 'cAfter                                              ', cAfter, "*" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
