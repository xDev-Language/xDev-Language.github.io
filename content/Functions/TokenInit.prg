/*
 * $DOC$
 * $NAME$
 * TokenInit()
 *
 * $ONELINER$
 * Initialize the environment for the incremental tokenizer
 *
 * $SYNTAX$
 * TokenInit( [@cString], [cDelimiter], [nSkipWidth], [@cTokenEnv] ) --> lSuccess
 *
 * $ARGUMENTS$
 * `cString`: the string to split. Without it TokenNext() starts again from
 * the first token.
 *
 * `cDelimiter`: the characters that end a token. The default is the space,
 * the tab, the line end, the punctuation marks and `/\<>()^#&%+-*`.
 *
 * `nSkipWidth`: how many delimiters in a row count as one. The default 0
 * means any number.
 *
 * `cTokenEnv`: a variable given with `@` for the environment. Without it the
 * global environment is used.
 *
 * $RETURNS$
 * `.T.` when the tokens are ready. `.F.` when `cString` is left out and there
 * is nothing to start again.
 *
 * $DESCRIPTION$
 * TokenInit() finds all the tokens at once. Then TokenNext() returns them
 * one by one and TokenEnd() tells when they are over. For many tokens this
 * is faster than Token(), which begins from the start each time.
 *
 * There is one global environment. To split two texts at the same time give
 * each of them its own variable.
 *
 * $NOTES$
 * `cString` does not change. TokenInit() makes a copy, so the variable can be
 * used for something else.
 *
 * Each character of `cDelimiter` is a delimiter. Only ASCII characters work.
 *
 * An argument of a wrong type raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TokenInit( cString, "!?.,-" ) OK
 * TokenNum()                    OK
 * TokenNext()                   OK
 * TokenNext()                   OK
 * cString                       OK
 * TokenInit()                   OK
 * TokenNext()                   OK
 * TokenInit( "p q", , , @cEnv ) OK
 * TokenNext( , , @cEnv )        OK
 * TokenNext()                   OK
 * TokenNext( , , @cEnv )        OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Token(), TokenEnd(), TokenExit(), TokenNext(), TokenNum()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cString := "A.B-C,D!E??"
   LOCAL cEnv    := ""

   Check( 'TokenInit( cString, "!?.,-" ) ', TokenInit( cString, "!?.,-" ), .T. )
   Check( 'TokenNum()                    ', TokenNum(), 5 )
   Check( 'TokenNext()                   ', TokenNext(), "A" )
   Check( 'TokenNext()                   ', TokenNext(), "B" )
   Check( 'cString                       ', cString, "A.B-C,D!E??" )
   Check( 'TokenInit()                   ', TokenInit(), .T. )
   Check( 'TokenNext()                   ', TokenNext(), "A" )
   Check( 'TokenInit( "p q", , , @cEnv ) ', TokenInit( "p q", , , @cEnv ), .T. )
   Check( 'TokenNext( , , @cEnv )        ', TokenNext( , , @cEnv ), "p" )
   Check( 'TokenNext()                   ', TokenNext(), "B" )
   Check( 'TokenNext( , , @cEnv )        ', TokenNext( , , @cEnv ), "q" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
