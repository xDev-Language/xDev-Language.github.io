/*
 * $DOC$
 * $NAME$
 * GtIsFontDrawBox()
 *
 * $ONELINER$
 * Check whether the driver draws the box characters itself
 *
 * $SYNTAX$
 * GtIsFontDrawBox() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the screen driver draws the box characters and the blocks
 * itself, `.F.` when it takes them from the font or the driver does not
 * have this attribute.
 *
 * $DESCRIPTION$
 * GtIsFontDrawBox() gives the state set with GtSetFontDrawBox(). The
 * characters concerned are the box drawing characters from U+2500 to
 * U+257F and the blocks from U+2580 to U+259F. When the driver draws them
 * itself, lines and blocks fill the whole cell, so frames join without
 * gaps between the rows.
 *
 * - GTWVT starts with `.T.`.
 * - GTXWC starts with `.F.`.
 * - GTSDL3 and GTGLFW always return `.F.`.
 * - GTANSI always returns `.F.`.
 *
 * $NOTES$
 * The state is one bit of the font attributes of the driver. GtIsFontDrawBox()
 * reads the attributes again at every call, so the result follows
 * GtSetFontDrawBox() at once.
 *
 * GtIsFontDrawBox() only reads the state. An argument given to it is
 * ignored.
 *
 * GtIsFontDrawBox() needs a screen driver. Without one it raises an error.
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
 * GtSetFontDrawBox(), GtIsFontClearBackground(), GtIsFontNoStretch(), GtSetGlyph(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsFontDrawBox()

   s_Check( 'GtIsFontDrawBox() is logical    ', ValType( lOld ), "L" )
   s_Check( 'Text terminal: .F.              ', IIF( GtIsGraphic(), .F., lOld ), .F. )
   s_Check( 'An argument is ignored          ', GtIsFontDrawBox( 1 ), lOld )

   GtSetFontDrawBox( .F. )
   s_Check( 'After GtSetFontDrawBox( .F. )   ', GtIsFontDrawBox(), .F. )

   GtSetFontDrawBox( .T. )
   s_Check( 'After GtSetFontDrawBox( .T. )   ', ValType( GtIsFontDrawBox() ), "L" )

   GtSetFontDrawBox( lOld )
   s_Check( 'State restored                  ', GtIsFontDrawBox(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
