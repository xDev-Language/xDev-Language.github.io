/*
 * $DOC$
 * $NAME$
 * TokenNum()
 *
 * $ONELINER$
 * Return the number of tokens in a tokenizer environment
 *
 * $SYNTAX$
 * TokenNum( [@cTokenEnv] ) --> nTokenCount
 *
 * $ARGUMENTS$
 * `cTokenEnv`: the variable that was given to TokenInit(). Without it the
 * global environment is used.
 *
 * $RETURNS$
 * The number of all tokens. 0 without TokenInit().
 *
 * $DESCRIPTION$
 * TokenNum() counts all the tokens that TokenInit() found, also those that
 * TokenNext() has already returned. It is good for a progress bar.
 *
 * $NOTES$
 * NumToken() counts the tokens of any string, without TokenInit().
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TokenInit( "one two three" )         OK
 * TokenNum()                           OK
 * TokenInit( "one,two,,four", ",", 1 ) OK
 * TokenNum()                           OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * NumToken(), TokenEnd(), TokenInit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'TokenInit( "one two three" )         ', TokenInit( "one two three" ), .T. )
   Check( 'TokenNum()                           ', TokenNum(), 3 )
   Check( 'TokenInit( "one,two,,four", ",", 1 ) ', TokenInit( "one,two,,four", ",", 1 ), .T. )
   Check( 'TokenNum()                           ', TokenNum(), 4 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
