/*
 * $DOC$
 * $NAME$
 * GetClearA()
 *
 * $ONELINER$
 * Return the default color attribute for clearing the screen
 *
 * $SYNTAX$
 * GetClearA( ) --> nClearAttribute
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The color as a number from 0 to 255. When the program starts it is 7, which
 * is `"W/N"`.
 *
 * $DESCRIPTION$
 * This is the color that ClEol(), ClWin(), ClearEol() and ClearWin() use when
 * no other one is given. SetClearA() sets it.
 *
 * A function that changes the color can read it first and set it back at the
 * end.
 *
 * $NOTES$
 * NToColor() turns the number into a color string.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * GetClearA()                    OK
 * NToColor( GetClearA(), .T. )   OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * GetClearB(), NToColor(), SetClearA()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'GetClearA()                    ', GetClearA(), 7 )
   Check( 'NToColor( GetClearA(), .T. )   ', NToColor( GetClearA(), .T. ), "W/N" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
