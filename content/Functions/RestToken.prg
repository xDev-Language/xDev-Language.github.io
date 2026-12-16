/*
 * $DOC$
 * $NAME$
 * RestToken()
 *
 * $ONELINER$
 * Restore the global environment of the incremental tokenizer
 *
 * $SYNTAX$
 * RestToken( cSavedTokenEnv ) --> cNullString
 *
 * $ARGUMENTS$
 * `cSavedTokenEnv`: the string that SaveToken() returned.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * RestToken() brings back the text and the place saved by SaveToken(), and
 * TokenNext() goes on from there.
 *
 * A function that uses TokenInit() should save the global environment first
 * and restore it at the end. Then it does not disturb the program that calls
 * it.
 *
 * $NOTES$
 * A string that SaveToken() did not return clears the environment.
 *
 * `cSavedTokenEnv` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * lReady                           OK
 * TokenNext()                      OK
 * Len( cSaved := SaveToken() ) > 0 OK
 * TokenInit( "x y" )               OK
 * RestToken( cSaved )              OK
 * TokenNext()                      OK
 * RestToken( "bad" )               OK
 * TokenNum()                       OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * SaveToken(), TokenInit()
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
   Check( 'RestToken( cSaved )              ', RestToken( cSaved ), "" )
   Check( 'TokenNext()                      ', TokenNext(), "two" )
   Check( 'RestToken( "bad" )               ', RestToken( "bad" ), "" )
   Check( 'TokenNum()                       ', TokenNum(), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
