/*
 * $DOC$
 * $NAME$
 * GtIsFontClearBackground()
 *
 * $ONELINER$
 * Check whether the background of a cell is cleared before its character
 *
 * $SYNTAX$
 * GtIsFontClearBackground() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the font attributes of the driver say that the background of
 * a cell is filled before its character is drawn, `.F.` when they do not
 * or the driver does not have this attribute.
 *
 * $DESCRIPTION$
 * GtIsFontClearBackground() gives the state set with
 * GtSetFontClearBackground(). The result is the bit the driver reports. It
 * does not always tell how the driver draws:
 *
 * - GTXWC starts with `.T.` and follows the bit when it draws.
 * - GTWVT starts with `.F.`, but it fills the background of every cell in
 *   any case. The bit is only kept and returned.
 * - GTSDL3 and GTGLFW always return `.T.`.
 * - GTANSI always returns `.F.`.
 *
 * $NOTES$
 * The state is one bit of the font attributes of the driver.
 * GtIsFontClearBackground() reads the attributes again at every call, so
 * the result follows GtSetFontClearBackground() at once.
 *
 * GtIsFontClearBackground() only reads the state. An argument given to it
 * is ignored.
 *
 * GtIsFontClearBackground() needs a screen driver. Without one it raises
 * an error.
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
 * GtSetFontClearBackground(), GtIsFontDrawBox(), GtIsFontNoStretch(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsFontClearBackground()

   s_Check( 'GtIsFontClearBackground() is logical ', ValType( lOld ), "L" )
   s_Check( 'Text terminal: .F.                   ', IIF( GtIsGraphic(), .F., lOld ), .F. )
   s_Check( 'An argument is ignored               ', GtIsFontClearBackground( 1 ), lOld )

   GtSetFontClearBackground( .T. )
   s_Check( 'After .T.: on in a graphic driver    ', GtIsFontClearBackground(), GtIsGraphic() )

   GtSetFontClearBackground( .F. )
   s_Check( 'After .F.: still logical             ', ValType( GtIsFontClearBackground() ), "L" )

   GtSetFontClearBackground( lOld )
   s_Check( 'State restored                       ', GtIsFontClearBackground(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
