/*
 * $DOC$
 * $NAME$
 * TokenAt()
 *
 * $ONELINER$
 * Return the start and end position of a token
 *
 * $SYNTAX$
 * TokenAt( [lNextDelimiter], [nCount], [@cTokenEnv] ) --> nPosition
 *
 * $ARGUMENTS$
 * `lNextDelimiter`: `.T.` gives the position right after the token. The
 * default `.F.` gives the position where it begins.
 *
 * `nCount`: the number of the token. By default the one that TokenNext()
 * returned last.
 *
 * `cTokenEnv`: the variable that was given to TokenInit(). Without it the
 * global environment is used.
 *
 * $RETURNS$
 * The position in the string given to TokenInit(). 0 when there is no such
 * token or TokenNext() was not called yet.
 *
 * $DESCRIPTION$
 * TokenNext() returns the text of a token and TokenAt() its place. With both
 * positions the token can be marked or changed in the original string.
 *
 * $NOTES$
 * The position counts characters, not bytes.
 *
 * TokenAt() does not move to the next token.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * lReady         OK
 * TokenAt()      OK
 * TokenNext()    OK
 * TokenAt()      OK
 * TokenNext()    OK
 * TokenAt()      OK
 * TokenAt( .T. ) OK
 * TokenAt( , 4 ) OK
 * TokenAt( , 5 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AtToken(), TokenInit(), TokenNext()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lReady := TokenInit( "This is a search, 234" )

   Check( 'lReady         ', lReady, .T. )
   Check( 'TokenAt()      ', TokenAt(), 0 )
   Check( 'TokenNext()    ', TokenNext(), "This" )
   Check( 'TokenAt()      ', TokenAt(), 1 )
   Check( 'TokenNext()    ', TokenNext(), "is" )
   Check( 'TokenAt()      ', TokenAt(), 6 )
   Check( 'TokenAt( .T. ) ', TokenAt( .T. ), 8 )
   Check( 'TokenAt( , 4 ) ', TokenAt( , 4 ), 11 )
   Check( 'TokenAt( , 5 ) ', TokenAt( , 5 ), 19 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
