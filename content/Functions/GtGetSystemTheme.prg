/*
 * $DOC$
 * $NAME$
 * GtGetSystemTheme()
 *
 * $ONELINER$
 * Return whether the system uses a light or a dark theme
 *
 * $SYNTAX$
 * GtGetSystemTheme() --> cTheme
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * A string in capital letters:
 *
 * - "LIGHT": the user chose a light theme for programs.
 * - "DARK": the user chose a dark theme for programs.
 * - "UNKNOWN": the driver could not find out, or the user chose no
 *   preference.
 *
 * An empty string in a text terminal.
 *
 * $DESCRIPTION$
 * A program can read the theme at the start and choose its colors to
 * match the desktop. The driver asks the system at every call, so the
 * result follows a change made while the program runs. There are no
 * constants for the values, the program compares the strings.
 *
 * - GTWVT, and GTGLFW on Windows, read the setting of the current user
 *   that tells whether programs use the light theme: "LIGHT" when it is
 *   on, "DARK" when it is off, "UNKNOWN" when the setting cannot be read.
 * - GTXWC, and GTGLFW on Linux, start a system command that asks the
 *   settings service of the desktop for the preferred color scheme:
 *   "DARK" for a dark preference, "LIGHT" for a light one, "UNKNOWN" for
 *   no preference, a desktop without the service or a system without the
 *   command. The command waits at most one second for the answer. GTXWC
 *   gives up after two seconds in all and keeps its window alive while it
 *   waits.
 * - GTSDL3 returns the theme that the graphics library reports for the
 *   system, "UNKNOWN" when it reports none.
 * - GTGLFW on other systems always returns "UNKNOWN".
 * - GTANSI returns an empty string: a terminal does not report a theme.
 *
 * $NOTES$
 * On Linux the call can take a moment, because it starts another program.
 * Call GtGetSystemTheme() at the start or when the user asks, not in a
 * loop that draws the screen.
 *
 * GtGetSystemTheme() only reads the theme. An argument is ignored and
 * raises no error.
 *
 * GtGetSystemTheme() needs a screen driver. Without one it raises error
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
 * GtIsGraphic(), GtGetVersion(), GtGetDisplayScale()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cTheme := GtGetSystemTheme()
   LOCAL lKnown := cTheme == "LIGHT" .OR. cTheme == "DARK" .OR. cTheme == "UNKNOWN"
   LOCAL cColor := SetColor()

   s_Check( 'GtGetSystemTheme() is a string    ', ValType( cTheme ), "C" )
   s_Check( 'Graphic driver gives a known value', IIF( GtIsGraphic(), lKnown, .T. ), .T. )
   s_Check( 'Text driver gives ""              ', IIF( GtIsGraphic(), "", cTheme ), "" )
   s_Check( 'Argument ignored, no error        ', s_ErrorCode( {|| GtGetSystemTheme( 1 ) } ), 0 )

   ? "Theme:", cTheme

   // colors that follow the theme of the system
   IF cTheme == "DARK"
      SetColor( "W/N" )
   ELSE
      SetColor( "N/W" )
   ENDIF
   ? "These colors follow the theme"
   SetColor( cColor )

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
