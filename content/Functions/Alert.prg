/*
 * $DOC$
 * $NAME$
 * Alert()
 *
 * $ONELINER$
 * Display a simple modal dialog box
 *
 * $SYNTAX$
 * Alert( cMessage, [aOptions], [cColor], [nDelay] ) --> nChoice
 *
 * $ARGUMENTS$
 * `cMessage`: the message text. A semicolon or a line break starts a new
 * line. In the text box, a non-string value shows an empty message.
 * `aOptions`: an array of button labels. Omit it or pass `NIL` or an empty
 * array for a single confirmation button. The text box labels it `Ok`.
 * A non-string item gives a blank label in the text box.
 * `cColor`: the color string for the text box, such as `"W+/B"`. The
 * highlighted button swaps the foreground and background colors and drops
 * intensity and blink. If the color is omitted or invalid, the defaults
 * are `"W+/R"` for the box and `"W+/B"` for the highlighted button.
 * `nDelay`: seconds to wait for input. The text box starts a new wait
 * after each input event. Omit the delay or pass `NIL` or a number below
 * `0.01` to wait without a timeout in the text box.
 *
 * $RETURNS$
 * The chosen button number, starting at 1. The text box returns 0 when
 * you press Esc or the wait times out.
 *
 * $DESCRIPTION$
 * Alert() shows a text box in the center of the screen. It wraps wide
 * lines at spaces when possible. It leaves four rows for the frame and
 * the buttons. On a very short screen it shows one line of text.
 * When the box closes, it restores the screen under it, the cursor
 * position and the cursor shape.
 *
 * Left and Shift+Tab move to the previous button. Right and Tab move to
 * the next button. Both wrap around. Press Enter or Space to choose the
 * highlighted button. Click a button or type the first letter of its
 * label to choose it directly. The letter can be upper or lower case.
 * The text box stays centered when the window is resized.
 *
 * $NOTES$
 * Alert() needs a screen driver. If no driver is active, it raises error
 * 1901. Omitting `cMessage` or passing a wrong type for an optional
 * argument raises error 1102.
 *
 * `GtSetAlertMsgBox( .T. )` enables a separate message box on supported
 * drivers. The color argument applies to the text box. GTWVT, GTGLFW and
 * GTSDL3 use the text box when the delay is at least `0.01` seconds.
 * GTXWC supports a timed message box. On timeout, it returns the number of
 * the highlighted button.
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
 * AChoice(), SetColor(), ColorToN(), Alert() test
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nChoice

   nChoice := Alert( "Save the changes?;Choose Yes or No.", { "Yes", "No" }, "W+/B", 5 )
   QOut( "Choice:", nChoice )
   Inkey( 0 )

RETURN
