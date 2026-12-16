/*
 * $DOC$
 * $NAME$
 * SaveToken()
 *
 * $ONELINER$
 * Save the global environment of the incremental tokenizer
 *
 * $SYNTAX$
 * SaveToken( ) --> cGlobalTokenEnv
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The global environment as a string. An empty string when there is none.
 *
 * $DESCRIPTION$
 * SaveToken() keeps the text given to TokenInit() and the place that
 * TokenNext() has reached. RestToken() brings them back.
 *
 * There is only one global environment, so save it before a second
 * TokenInit().
 *
 * $NOTES$
 * The string is not text. Keep it only for RestToken().
 *
 * TokenInit() with its own variable needs no saving.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * lReady                           OK
 * TokenNext()                      OK
 * Len( cSaved := SaveToken() ) > 0 OK
 * TokenInit( "x y" )               OK
 * TokenNext()                      OK
 * RestToken( cSaved )              OK
 * TokenNext()                      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * RestToken(), TokenExit(), TokenInit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lReady := TokenInit( "one two three" )
   LOCAL cSaved := ""

   Check( 'lReady                           ', lReady, .T. )
   Check( 'TokenNext()                      ', TokenNext(), "one" )
   Check( 'Len( cSaved := SaveToken() ) > 0 ', Len( cSaved := SaveToken() ) > 0, .T. )
   Check( 'TokenInit( "x y" )               ', TokenInit( "x y" ), .T. )
   Check( 'TokenNext()                      ', TokenNext(), "x" )
   Check( 'RestToken( cSaved )              ', RestToken( cSaved ), "" )
   Check( 'TokenNext()                      ', TokenNext(), "two" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
