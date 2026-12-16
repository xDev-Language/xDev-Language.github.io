/*
 * $DOC$
 * $NAME$
 * IsColour()
 *
 * $ONELINER$
 * Check whether the screen shows colors, the same as IsColor()
 *
 * $SYNTAX$
 * IsColour() --> lColour
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the program has a screen driver.
 *
 * $DESCRIPTION$
 * IsColour() is a second name of IsColor(). It calls the same code and
 * gives the same result: `.T.` in every screen driver, GTWVT, GTXWC,
 * GTSDL3, GTGLFW and GTANSI.
 *
 * $NOTES$
 * IsColour() needs a screen driver. Without one it raises error 1901.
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
 * IsColor(), SetColor()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'IsColour() gives .T.            ', IsColour(), .T. )
   s_Check( 'IsColour() == IsColor()         ', IsColour(), IsColor() )

   // wait for a key before the window closes
   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
