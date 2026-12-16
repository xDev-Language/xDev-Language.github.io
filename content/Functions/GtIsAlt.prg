/*
 * $DOC$
 * $NAME$
 * GtIsAlt()
 *
 * $ONELINER$
 * Check whether an Alt key is down
 *
 * $SYNTAX$
 * GtIsAlt() --> lDown
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the screen driver reports the left or the right Alt key as
 * pressed, otherwise `.F.`. A driver that does not report the keyboard
 * returns `.F.`.
 *
 * $DESCRIPTION$
 * GtIsAlt() does not look at a key code. It asks the screen driver for
 * the state of the keyboard at the time of the call and tests the Alt
 * bit. To know whether Alt was held with one key that Inkey() returned,
 * use GtKeyMod() with that key code.
 *
 * How fresh the state is depends on the driver:
 *
 * - GTXWC asks the display at the moment of the call. The result is the
 *   live keyboard, also when the window has no focus. The Meta keys and
 *   the AltGr key also count as Alt.
 * - GTWVT, GTSDL3 and GTGLFW return the state at the last keyboard event
 *   the window has read. Inkey() and the other functions that wait for
 *   keys read these events.
 * - GTANSI does not report the keyboard and always returns `.F.`.
 *
 * $NOTES$
 * GtIsAlt() needs a screen driver. Without one it raises error 1901.
 * Arguments are ignored.
 *
 * The example checks only the type of the result, because the result
 * depends on the keys held down while it runs.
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
 * GtIsShift(), GtIsCtrl(), GtKeyMod(), KbdStat()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'GtIsAlt() is a logical value      ', ValType( GtIsAlt() ), "L" )
   s_Check( 'GtIsAlt( 1 ) ignores arguments    ', ValType( GtIsAlt( 1 ) ), "L" )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
