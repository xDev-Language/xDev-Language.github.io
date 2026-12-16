/*
 * $DOC$
 * $NAME$
 * TokenExit()
 *
 * $ONELINER$
 * Release memory resources of the global tokenizer environment
 *
 * $SYNTAX$
 * TokenExit( ) --> lSuccess
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * Always `.T.`.
 *
 * $DESCRIPTION$
 * TokenInit() keeps a copy of the text and the places of its tokens.
 * TokenExit() frees this memory. Call it after the last token of a long
 * text.
 *
 * $NOTES$
 * Afterwards TokenNum() is 0 and TokenEnd() is `.T.`.
 *
 * An environment in a variable is not touched. It goes away with the
 * variable.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * lReady      OK
 * TokenNum()  OK
 * TokenExit() OK
 * TokenNum()  OK
 * TokenNext() OK
 * TokenEnd()  OK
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

   LOCAL lReady := TokenInit( "a b" )

   Check( 'lReady      ', lReady, .T. )
   Check( 'TokenNum()  ', TokenNum(), 2 )
   Check( 'TokenExit() ', TokenExit(), .T. )
   Check( 'TokenNum()  ', TokenNum(), 0 )
   Check( 'TokenNext() ', TokenNext(), "" )
   Check( 'TokenEnd()  ', TokenEnd(), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
