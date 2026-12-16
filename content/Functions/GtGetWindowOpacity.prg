/*
 * $DOC$
 * $NAME$
 * GtGetWindowOpacity()
 *
 * $ONELINER$
 * Return the opacity of the window
 *
 * $SYNTAX$
 * GtGetWindowOpacity() --> nOpacity
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The opacity of the window as a number from 0 to 1. 1 is a solid window,
 * 0 an invisible one, 0.5 a window half transparent. A driver without a
 * window returns 0.
 *
 * $DESCRIPTION$
 * GtGetWindowOpacity() gives the current opacity of the whole window, the
 * text and its background together. GtSetWindowOpacity() changes it.
 *
 * - GTWVT returns the value it keeps for the window. It is 1 when the
 *   program starts and the last value set by GtSetWindowOpacity() after
 *   that, also before the window opens.
 * - GTXWC reads the opacity stored at the window. Without a stored value
 *   it returns 1. The value is stored with a precision of 32 bits, so it
 *   can differ from the one set in the last decimal places.
 * - GTSDL3 and GTGLFW ask the system for the opacity of their window. On a
 *   system that cannot make a window transparent the value stays 1.
 * - GTANSI has no window and returns 0.
 *
 * $NOTES$
 * The result is a number with decimals. Compare it with a small tolerance,
 * not with `==`.
 *
 * GtGetWindowOpacity() only reads the value. An argument given to it is
 * ignored.
 *
 * GtGetWindowOpacity() needs a screen driver. Without one it raises an
 * error.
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
 * GtSetWindowOpacity(), GtIsGraphic(), GtIsAlwaysOnTop()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nOld := GtGetWindowOpacity()

   s_Check( 'GtGetWindowOpacity() is numeric ', ValType( nOld ), "N" )
   s_Check( 'Value from 0 to 1               ', nOld >= 0 .AND. nOld <= 1, .T. )
   s_Check( 'Text driver gives 0             ', IIF( GtIsGraphic(), 0, nOld ), 0 )

   // half transparent for a moment
   GtSetWindowOpacity( 0.5 )
   Inkey( 0.5 )
   s_Check( 'After 0.5 still from 0 to 1     ', GtGetWindowOpacity() >= 0 .AND. GtGetWindowOpacity() <= 1, .T. )

   // the opacity read at the start comes back, 1 if that value was not valid
   GtSetWindowOpacity( IIF( nOld >= 0 .AND. nOld <= 1, nOld, 1 ) )
   Inkey( 0.5 )
   s_Check( 'Opacity restored                ', Abs( GtGetWindowOpacity() - nOld ) < 0.01, .T. )

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
