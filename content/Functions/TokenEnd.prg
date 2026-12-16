/*
 * $DOC$
 * $NAME$
 * TokenEnd()
 *
 * $ONELINER$
 * Test if tokens can still be found with TokenNext()
 *
 * $SYNTAX$
 * TokenEnd( [@cTokenEnv] ) --> lTokenEnd
 *
 * $ARGUMENTS$
 * `cTokenEnv`: the variable that was given to TokenInit(). Without it the
 * global environment is used.
 *
 * $RETURNS$
 * `.T.` when there are no more tokens, `.F.` when TokenNext() can still
 * return one.
 *
 * $DESCRIPTION$
 * TokenEnd() is the condition of a loop over all tokens:
 * `DO WHILE ! TokenEnd()`.
 *
 * $NOTES$
 * An empty token is also a token, so do not test TokenNext() for an empty
 * string to find the end.
 *
 * Without TokenInit() the result is `.T.`.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * lReady      OK
 * TokenEnd()  OK
 * TokenNext() OK
 * TokenEnd()  OK
 * TokenNext() OK
 * TokenEnd()  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * TokenInit(), TokenNext(), TokenNum()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lReady := TokenInit( "a b" )

   Check( 'lReady      ', lReady, .T. )
   Check( 'TokenEnd()  ', TokenEnd(), .F. )
   Check( 'TokenNext() ', TokenNext(), "a" )
   Check( 'TokenEnd()  ', TokenEnd(), .F. )
   Check( 'TokenNext() ', TokenNext(), "b" )
   Check( 'TokenEnd()  ', TokenEnd(), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
