/*
 * $DOC$
 * $NAME$
 * GtSetCursorBlinkRate()
 *
 * $ONELINER$
 * Set the blink rate of the cursor in milliseconds
 *
 * $SYNTAX$
 * GtSetCursorBlinkRate( nRate ) --> NIL
 *
 * $ARGUMENTS$
 * `nRate`: the time in milliseconds the cursor stays shown, and then
 * hidden, while it blinks. 0 stops the blinking. A number with a fraction
 * is cut to its whole part.
 *
 * $RETURNS$
 * NIL. The rate from before the call is not returned. Read it first with
 * GtGetCursorBlinkRate().
 *
 * $DESCRIPTION$
 * GtSetCursorBlinkRate() sets how fast the cursor blinks.
 * GtGetCursorBlinkRate() returns the new rate at once. All five drivers
 * start with 500.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW draw the cursor themselves and blink
 *   it at the new rate. GTWVT, GTXWC and GTGLFW show the cursor at once
 *   and start the new rate from there. GTXWC and GTGLFW show the cursor
 *   steady while the window does not have the focus.
 * - GTANSI keeps the rate. On Linux it asks the terminal for a blinking
 *   cursor when the rate is above 0 and for a steady one with 0. The
 *   terminal decides the speed. On Windows GTANSI only keeps the value.
 *
 * The rate is about the cursor only. The blinking color of SetColor(),
 * the `*` in a color string, does not depend on it.
 *
 * $NOTES$
 * A negative rate is taken as 0 in GTWVT, GTXWC, GTSDL3 and GTANSI.
 * GTGLFW ignores it and keeps the rate it had.
 *
 * GtSetCursorBlinkRate() needs a screen driver. Without one it raises
 * error 1901. `nRate` that is missing or not a number raises argument
 * error 1102, also without a screen driver.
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
 * GtGetCursorBlinkRate(), SetColor(), GtIsGraphic()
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

   s_Check( 'GtSetCursorBlinkRate() gives NIL', GtSetCursorBlinkRate( 250 ), NIL )
   s_Check( 'Rate 250                        ', GtGetCursorBlinkRate(), 250 )

   GtSetCursorBlinkRate( 300.7 )
   s_Check( 'Rate 300.7 is cut to 300        ', GtGetCursorBlinkRate(), 300 )

   GtSetCursorBlinkRate( 0 )
   s_Check( 'Rate 0: no blinking             ', GtGetCursorBlinkRate(), 0 )

   // GTGLFW keeps 300, the other drivers take 0
   GtSetCursorBlinkRate( 300 )
   GtSetCursorBlinkRate( -100 )
   s_Check( 'Negative rate: 0 or kept        ', AScan( { 0, 300 }, GtGetCursorBlinkRate() ) > 0, .T. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetCursorBlinkRate() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetCursorBlinkRate( NIL ) } ), 1102 )
   s_Check( 'Text: error 1102                ', s_ErrorCode( {|| GtSetCursorBlinkRate( "250" ) } ), 1102 )

   GtSetCursorBlinkRate( nOld )
   s_Check( 'Rate restored                   ', GtGetCursorBlinkRate(), nOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
