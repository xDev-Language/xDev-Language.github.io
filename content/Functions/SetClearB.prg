/*
 * $DOC$
 * $NAME$
 * SetClearB()
 *
 * $ONELINER$
 * Set the default character attribute for clearing the screen
 *
 * $SYNTAX$
 * SetClearB( [xChar] ) --> cNull
 *
 * $ARGUMENTS$
 * `xChar`: the character, as a string or a code. Without it the character is
 * a space again.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * SetClearB() sets the character that ClEol(), ClWin(), ClearEol() and
 * ClearWin() fill the screen with when no other one is given. Cls(), CLS and
 * CLEAR SCREEN use it too. A character such as `"░"` gives a background with
 * a pattern. SetClearA() sets the color.
 *
 * $NOTES$
 * Of a longer `xChar` only the first character is used.
 *
 * `xChar` that is not a string or a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * GetClearB() after SetClearB( "." ) OK
 * GetClearB() after SetClearB()      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Cls(), ClWin(), GetClearB(), SetClearA()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   SetClearB( "." )
   Check( 'GetClearB() after SetClearB( "." ) ', GetClearB(), Asc( "." ) )

   SetClearB()
   Check( 'GetClearB() after SetClearB()      ', GetClearB(), 32 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
