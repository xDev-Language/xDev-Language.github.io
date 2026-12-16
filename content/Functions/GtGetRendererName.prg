/*
 * $DOC$
 * $NAME$
 * GtGetRendererName()
 *
 * $ONELINER$
 * Return the name of the way the screen driver draws its window
 *
 * $SYNTAX$
 * GtGetRendererName() --> cName
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * A string that names how the window is drawn. An empty string in a text
 * terminal.
 *
 * $DESCRIPTION$
 * A graphic driver draws the cells of the screen with a part of the
 * system or of the graphics library. GtGetRendererName() returns a short
 * description of it, for a log or a report of a problem. The text is meant
 * for people: its form differs from driver to driver and it can change
 * between machines.
 *
 * - GTWVT returns a fixed text: its short name, a slash and the name of
 *   the drawing interface of Windows it uses.
 * - GTXWC returns a fixed text: the name of the system library of the
 *   display and the words "software canvas". The driver draws the screen
 *   into an image of its own and copies it to the window.
 * - GTSDL3 returns "SDL3/" followed by the name of the renderer that the
 *   graphics library chose for the window, which depends on the system
 *   and on the graphics card. Nothing follows the slash when the library
 *   gives no name.
 * - GTGLFW returns its short name and the name of the 3D interface,
 *   followed by the name of the renderer and its version as the driver of
 *   the graphics card reports them. "unknown renderer" or "unknown
 *   version" take their place when they are not reported. GTGLFW reads the
 *   names again at every call.
 * - GTANSI returns an empty string.
 *
 * $NOTES$
 * GtGetRendererName() only reads the name. An argument is ignored and
 * raises no error.
 *
 * GtGetRendererName() needs a screen driver. Without one it raises error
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
 * GtGetVersion(), GtIsGraphic(), GtGetPixelDensity()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cName := GtGetRendererName()

   s_Check( 'GtGetRendererName() is a string   ', ValType( cName ), "C" )
   s_Check( 'Graphic driver gives a name       ', IIF( GtIsGraphic(), Empty( cName ), .F. ), .F. )
   s_Check( 'Text driver gives ""              ', IIF( GtIsGraphic(), "", cName ), "" )
   s_Check( 'Argument ignored, no error        ', s_ErrorCode( {|| GtGetRendererName( 1 ) } ), 0 )

   ? "Driver:", GtGetVersion()
   ? "Renderer:", cName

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
