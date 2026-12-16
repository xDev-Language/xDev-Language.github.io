/*
 * $DOC$
 * $NAME$
 * IsColor()
 *
 * $ONELINER$
 * Check whether the screen shows colors
 *
 * $SYNTAX$
 * IsColor() --> lColor
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the program has a screen driver.
 *
 * $DESCRIPTION$
 * IsColor() tells whether the program can use colors on the screen. Every
 * screen driver of xDev shows colors, so the answer is always `.T.`:
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW draw their own window in colors.
 * - GTANSI returns `.T.` as well. It does not ask the terminal whether it
 *   shows colors, it sends the colors in any case.
 *
 * A program can still ask IsColor() and choose its colors from the
 * result, for example with SetColor().
 *
 * IsColour() is the same function under a second name.
 *
 * $NOTES$
 * IsColor() needs a screen driver. Without one it raises error 1901.
 * Arguments are ignored.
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
 * IsColour(), SetColor(), SetBlink(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'IsColor() gives .T.             ', IsColor(), .T. )
   s_Check( 'IsColour() gives the same       ', IsColour(), IsColor() )
   s_Check( 'An argument is ignored          ', IsColor( "x" ), .T. )

   // wait for a key before the window closes
   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
