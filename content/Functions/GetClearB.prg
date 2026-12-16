/*
 * $DOC$
 * $NAME$
 * GetClearB()
 *
 * $ONELINER$
 * Return the default character for clearing the screen
 *
 * $SYNTAX$
 * GetClearB( ) --> nClearCharacter
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The code of the character. When the program starts it is 32, which is a
 * space.
 *
 * $DESCRIPTION$
 * This is the character that ClEol(), ClWin(), ClearEol() and ClearWin() fill
 * the screen with when no other one is given. SetClearB() sets it.
 *
 * $NOTES$
 * Chr() turns the code into the character.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * GetClearB()        OK
 * Chr( GetClearB() ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Chr(), GetClearA(), SetClearB()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'GetClearB()        ', GetClearB(), 32 )
   Check( 'Chr( GetClearB() ) ', Chr( GetClearB() ), " " )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
