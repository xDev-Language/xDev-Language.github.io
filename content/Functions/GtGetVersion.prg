/*
 * $DOC$
 * $NAME$
 * GtGetVersion()
 *
 * $ONELINER$
 * Return the name of the screen driver
 *
 * $SYNTAX$
 * GtGetVersion( [<lFull>] ) --> cVersion
 *
 * $ARGUMENTS$
 * <lFull> .T. returns the long name of the driver. .F. or NIL, or no
 * argument, returns the short name.
 *
 * $RETURNS$
 * The name of the screen driver as a string. It is not a version number.
 *
 * $DESCRIPTION$
 * GtGetVersion() tells which screen driver the program uses. The short
 * name is the name of the driver without the letters GT:
 *
 * - GTWVT: "WVT", the long name is "xDev: Windows GUI console (WVT)".
 * - GTXWC: "XWC", the long name is "xDev: " followed by the full name of
 *   the driver.
 * - GTSDL3: "SDL3", the long name is "xDev: SDL3".
 * - GTGLFW: "GLFW", the long name is "xDev: GLFW".
 * - GTANSI: "ANSI", the long name is "xDev: ANSI".
 *
 * Every long name starts with "xDev: ". The short name is the same on
 * every system, so a program can compare it to choose code for one
 * driver. GtIsGraphic() is the simpler test when the program only needs
 * to know whether the driver draws a window.
 *
 * $NOTES$
 * An argument that is not logical or NIL raises error 1102. The type of
 * the argument is checked before the driver, so this error comes first.
 *
 * GtGetVersion() needs a screen driver. Without one it raises error 1901.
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
 * GtIsGraphic(), GtGetRendererName(), GtGetTitle()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cShort := GtGetVersion()
   LOCAL cFull := GtGetVersion( .T. )

   s_Check( 'GtGetVersion() is a string         ', ValType( cShort ), "C" )
   s_Check( 'Short name is not empty            ', Empty( cShort ), .F. )
   s_Check( 'GtGetVersion( .T. ) is a string    ', ValType( cFull ), "C" )
   s_Check( 'Long name starts with "xDev: "     ', Left( cFull, 6 ), "xDev: " )
   s_Check( 'GtGetVersion( .F. ) is short name  ', GtGetVersion( .F. ), cShort )
   s_Check( 'GtGetVersion( NIL ) is short name  ', GtGetVersion( NIL ), cShort )
   s_Check( 'Number as argument gives 1102      ', s_ErrorCode( {|| GtGetVersion( 1 ) } ), 1102 )
   s_Check( 'String as argument gives 1102      ', s_ErrorCode( {|| GtGetVersion( "Y" ) } ), 1102 )

   ? "Driver:", cShort
   ? "Long name:", cFull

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
