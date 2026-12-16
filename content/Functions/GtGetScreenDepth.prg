/*
 * $DOC$
 * $NAME$
 * GtGetScreenDepth()
 *
 * $ONELINER$
 * Return the color depth of the screen in bits per pixel
 *
 * $SYNTAX$
 * GtGetScreenDepth() --> nBits
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of bits of one pixel of the screen of the program.
 *
 * $DESCRIPTION$
 * GtGetScreenDepth() tells how many bits the driver uses for the color of
 * one pixel of the screen on which it draws. GtGetDesktopDepth() returns
 * the depth of the monitor instead. The two values differ in some
 * drivers.
 *
 * - GTWVT, GTSDL3 and GTGLFW always return 32, whatever the depth of the
 *   monitor is.
 * - GTXWC returns the default color depth of the display, the same value
 *   as GtGetDesktopDepth().
 * - GTANSI returns the depth of the colors of the terminal: 24 when it
 *   shows RGB colors, 8 when it shows 256 colors and 4 when it shows 16
 *   colors. GtGetDesktopDepth() returns the same value.
 *
 * $NOTES$
 * Unlike GtGetScreenWidth() and GtGetScreenHeight(), GtGetScreenDepth()
 * returns a value other than 0 also in a text terminal.
 *
 * GtGetScreenDepth() only reads the depth. An argument is ignored and
 * raises no error.
 *
 * GtGetScreenDepth() needs a screen driver. Without one it raises error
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
 * GtGetScreenWidth(), GtGetScreenHeight(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nDepth := GtGetScreenDepth()

   s_Check( 'Result is a number             ', ValType( nDepth ), "N" )
   s_Check( 'Result is positive             ', nDepth > 0, .T. )

   IF GtIsGraphic()
      // The value depends on the driver and the display, so only its sign is checked
      s_Check( 'Graphic driver: depth > 0      ', nDepth > 0, .T. )
   ELSE
      // A text terminal has 16, 256 or RGB colors
      s_Check( 'Text driver: 4, 8 or 24 bits   ', nDepth == 4 .OR. nDepth == 8 .OR. nDepth == 24, .T. )
      s_Check( 'Text driver: same as desktop   ', nDepth, GtGetDesktopDepth() )
   ENDIF

   s_Check( 'An argument changes nothing    ', GtGetScreenDepth( 1 ), nDepth )
   s_Check( 'An argument raises no error    ', s_ErrorCode( {|| GtGetScreenDepth( "x" ) } ), 0 )

   // Wait for a key so that a graphic window stays open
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
