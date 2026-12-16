/*
 * $DOC$
 * $NAME$
 * GtGetWindowHandle()
 *
 * $ONELINER$
 * Return the handle of the window in the system
 *
 * $SYNTAX$
 * GtGetWindowHandle() --> pHandle
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * A pointer, ValType() "P", always. It holds the handle the system gave
 * to the window of the screen driver, or no address when there is no
 * window or the driver cannot give it.
 *
 * $DESCRIPTION$
 * The system knows every window by a handle. GtGetWindowHandle() returns
 * the handle of the window of the screen driver, so it can be passed to C
 * code, for example in a user library, that calls the system for that
 * window: to make it the owner of a dialog, to send it a message or to
 * change something the screen driver does not offer. xBase code itself
 * can only keep the pointer and pass it on.
 *
 * When the driver knows the window by a number, the number is turned into
 * a pointer with the same value, so the result is a pointer in every
 * driver.
 *
 * - GTWVT returns the Windows handle of its window. The window opens with
 *   the first output on the screen or the first wait for a key. Before
 *   that the pointer has no address.
 * - GTXWC returns the number of its window on the display of Linux, as a
 *   pointer.
 * - GTSDL3 returns the handle of the window of the system: on Windows the
 *   Windows handle, on Linux the number of the window on the display, or
 *   the pointer to the surface of the window under a display server that
 *   has no window numbers. The driver asks the graphics library again at
 *   every call, because on some systems the handle can change. A pointer
 *   without an address when no handle is found.
 * - GTGLFW returns the Windows handle on Windows. On Linux it returns the
 *   number of the window on the display only when the graphics library
 *   runs on a display with window numbers and is new enough to tell it,
 *   else a pointer without an address. On other systems the pointer has
 *   no address.
 * - GTANSI returns a pointer without an address: a terminal has no window
 *   of its own.
 *
 * $NOTES$
 * Empty() returns .F. for every pointer, also for a pointer without an
 * address, so it cannot tell whether a window was found.
 *
 * The handle belongs to the screen driver. Code that receives it must not
 * close or destroy the window.
 *
 * GtGetWindowHandle() only reads the handle. An argument is ignored and
 * raises no error.
 *
 * GtGetWindowHandle() needs a screen driver. Without one it raises error
 * 1901.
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
 * GtIsGraphic(), GtGetTitle(), GtGetWindowPos(), GtGetVersion()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL pHandle

   // output on the screen opens the window of a graphic driver
   ? "Driver:", GtGetVersion()

   pHandle := GtGetWindowHandle()

   s_Check( 'GtGetWindowHandle() is a pointer  ', ValType( pHandle ), "P" )
   s_Check( 'Second call is a pointer too      ', ValType( GtGetWindowHandle() ), "P" )
   s_Check( 'Argument ignored, no error        ', s_ErrorCode( {|| GtGetWindowHandle( 1 ) } ), 0 )

   Inkey( 0 )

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
