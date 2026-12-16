/*
 * $DOC$
 * $NAME$
 * SetClearA()
 *
 * $ONELINER$
 * Set the default color attribute for clearing the screen
 *
 * $SYNTAX$
 * SetClearA( [xColor] ) --> cNull
 *
 * $ARGUMENTS$
 * `xColor`: the color, as a color string or a number. Without it, or with an
 * empty string, the color is `"W/N"` again.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * SetClearA() sets the color that ClEol(), ClWin(), ClearEol() and ClearWin()
 * use when no other one is given. SetClearB() sets the character.
 *
 * Cls(), CLS and CLEAR SCREEN use the color too, but only when the program
 * has set it. Before that, and after SetClearA() without `xColor`, they clear
 * in the current color of SetColor().
 *
 * $NOTES$
 * It does not change SetColor().
 *
 * `SetClearA( GetClearA() )` sets a color, also when it was the default one:
 * Cls() then clears in this color. SetClearA() without `xColor` gives the
 * current color back to Cls().
 *
 * `xColor` that is not a string or a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Cls(), ClWin(), ColorToN(), GetClearA(), SetClearB()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   SetClearA( "W+/B" )
   Check( 'GetClearA() after SetClearA( "W+/B" ) ', GetClearA(), 31 )

   SetClearA()
   Check( 'GetClearA() after SetClearA()         ', GetClearA(), 7 )

   SetClearA( "W+/B" )
   SetClearA( "" )
   Check( 'GetClearA() after SetClearA( "" )     ', GetClearA(), 7 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
