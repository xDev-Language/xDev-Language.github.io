/*
 * $DOC$
 * $NAME$
 * GtIsScrollLock()
 *
 * $ONELINER$
 * Check whether Scroll Lock is on
 *
 * $SYNTAX$
 * GtIsScrollLock() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the screen driver reports Scroll Lock as on, otherwise
 * `.F.`. A driver that does not report Scroll Lock returns `.F.`.
 *
 * $DESCRIPTION$
 * GtIsScrollLock() asks the screen driver for the state of the keyboard
 * at the time of the call and tests the Scroll Lock bit. The result is
 * the on or off state of the lock, not whether the key is held down.
 *
 * How fresh the state is, and whether there is one, depends on the
 * driver:
 *
 * - GTXWC asks the display at the moment of the call. It knows Scroll
 *   Lock only when the keyboard map of the display has a modifier for
 *   it. Without one it always returns `.F.`.
 * - GTWVT and GTSDL3 return the state at the last keyboard event the
 *   window has read. Inkey() and the other functions that wait for keys
 *   read these events.
 * - GTGLFW does not report Scroll Lock and always returns `.F.`.
 * - GTANSI does not report the keyboard and always returns `.F.`.
 *
 * GtSetScrollLock() switches Scroll Lock with the drivers that can do it.
 *
 * $NOTES$
 * GtIsScrollLock() needs a screen driver. Without one it raises error
 * 1901. Arguments are ignored.
 *
 * The example checks only the type of the result, because the result
 * depends on the keyboard of the user.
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
 * GtSetScrollLock(), KSetScroll(), KbdStat()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'GtIsScrollLock() is a logical value   ', ValType( GtIsScrollLock() ), "L" )
   s_Check( 'GtIsScrollLock( 1 ) ignores arguments ', ValType( GtIsScrollLock( 1 ) ), "L" )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
