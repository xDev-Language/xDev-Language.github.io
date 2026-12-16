/*
 * $DOC$
 * $NAME$
 * TokenNext()
 *
 * $ONELINER$
 * Retrieve the next token from a string
 *
 * $SYNTAX$
 * TokenNext( [@]cString, [nTokenPos], [@cTokenEnv] ) --> cToken
 *
 * $ARGUMENTS$
 * `cString`: not used. TokenInit() already has a copy of the text.
 *
 * `nTokenPos`: the number of the token to get. Without it the next one.
 *
 * `cTokenEnv`: the variable that was given to TokenInit(), with `@`. Without
 * it the global environment is used.
 *
 * $RETURNS$
 * The token. An empty string when there are no more tokens.
 *
 * $DESCRIPTION$
 * Each call returns the next token of the text given to TokenInit(). With
 * `nTokenPos` it jumps to any token and the next call goes on from there.
 *
 * $NOTES$
 * Without `@` the variable `cTokenEnv` does not remember the place, so each
 * call returns the same token.
 *
 * `nTokenPos` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * lReady           OK
 * TokenNext()      OK
 * TokenNext()      OK
 * TokenNext()      OK
 * TokenNext()      OK
 * TokenNext()      OK
 * TokenNext()      OK
 * TokenNext( , 2 ) OK
 * TokenNext()      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * TokenAt(), TokenEnd(), TokenInit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lReady := TokenInit( "This is a search, 234" )

   Check( 'lReady           ', lReady, .T. )
   Check( 'TokenNext()      ', TokenNext(), "This" )
   Check( 'TokenNext()      ', TokenNext(), "is" )
   Check( 'TokenNext()      ', TokenNext(), "a" )
   Check( 'TokenNext()      ', TokenNext(), "search" )
   Check( 'TokenNext()      ', TokenNext(), "234" )
   Check( 'TokenNext()      ', TokenNext(), "" )
   Check( 'TokenNext( , 2 ) ', TokenNext( , 2 ), "is" )
   Check( 'TokenNext()      ', TokenNext(), "a" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
