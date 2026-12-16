/*
 * $DOC$
 * $NAME$
 * GtGetCursorBlinkRate()
 *
 * $ONELINER$
 * Return the blink rate of the cursor in milliseconds
 *
 * $SYNTAX$
 * GtGetCursorBlinkRate() --> nRate
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The time in milliseconds the cursor stays shown, and then hidden, while
 * it blinks. 0 when the cursor does not blink.
 *
 * $DESCRIPTION$
 * GtGetCursorBlinkRate() gives the rate set with GtSetCursorBlinkRate().
 * The driver keeps the rate itself, so the result follows
 * GtSetCursorBlinkRate() at once.
 *
 * All five drivers start with 500, half a second shown and half a second
 * hidden.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW draw the cursor themselves and blink
 *   it at this rate.
 * - GTANSI keeps the rate. On Linux it asks the terminal for a blinking
 *   cursor when the rate is above 0 and for a steady one with 0. The
 *   terminal decides the speed. On Windows GTANSI only keeps the value.
 *
 * $NOTES$
 * GtGetCursorBlinkRate() only reads the rate. An argument given to it is
 * ignored.
 *
 * GtGetCursorBlinkRate() needs a screen driver. Without one it raises
 * error 1901.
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
 * GtSetCursorBlinkRate(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nOld := GtGetCursorBlinkRate()

   s_Check( 'GtGetCursorBlinkRate() numeric  ', ValType( nOld ), "N" )
   s_Check( 'Starts with 500 ms              ', nOld, 500 )

   GtSetCursorBlinkRate( 250 )
   s_Check( 'After the rate 250              ', GtGetCursorBlinkRate(), 250 )

   GtSetCursorBlinkRate( 0 )
   s_Check( 'After the rate 0                ', GtGetCursorBlinkRate(), 0 )
   s_Check( 'An argument is ignored          ', GtGetCursorBlinkRate( 100 ), 0 )

   GtSetCursorBlinkRate( nOld )
   s_Check( 'Rate restored                   ', GtGetCursorBlinkRate(), nOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
