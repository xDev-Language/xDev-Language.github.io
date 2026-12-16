/*
 * $DOC$
 * $NAME$
 * TokenSep()
 *
 * $ONELINER$
 * Retrieve the separating characters of a token
 *
 * $SYNTAX$
 * TokenSep( [lRightSeparator] ) --> cSeparator
 *
 * $ARGUMENTS$
 * `lRightSeparator`: `.T.` gives the delimiter behind the token. The default
 * `.F.` gives the one in front of it.
 *
 * $RETURNS$
 * The delimiter. An empty string when the token stands at the beginning or
 * the end of the text.
 *
 * $DESCRIPTION$
 * TokenSep() tells which delimiters were around the token that Token()
 * returned last. In a sum such as `"32+45*70"` the tokens are the numbers
 * and the delimiters are the operators.
 *
 * $NOTES$
 * Token() can also put the delimiters in two variables.
 *
 * `lRightSeparator` that is not a logical value raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * cLast                          OK
 * TokenSep()                     OK
 * TokenSep( .T. )                OK
 * Token( "32+45*70", "+/-*", 2 ) OK
 * TokenSep()                     OK
 * TokenSep( .T. )                OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * NumToken(), Token()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cLast := Token( "Hello, World!" )

   Check( 'cLast                          ', cLast, "World" )
   Check( 'TokenSep()                     ', TokenSep(), "," )
   Check( 'TokenSep( .T. )                ', TokenSep( .T. ), "!" )
   Check( 'Token( "32+45*70", "+/-*", 2 ) ', Token( "32+45*70", "+/-*", 2 ), "45" )
   Check( 'TokenSep()                     ', TokenSep(), "+" )
   Check( 'TokenSep( .T. )                ', TokenSep( .T. ), "*" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
