/*
 * $DOC$
 * $NAME$
 * GtIsFontNoStretch()
 *
 * $ONELINER$
 * Check whether the glyphs keep their own size in a larger cell
 *
 * $SYNTAX$
 * GtIsFontNoStretch() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the driver draws the glyphs of its font in their own size,
 * `.F.` when it stretches them over the cell or the driver does not have
 * this attribute.
 *
 * $DESCRIPTION$
 * GtIsFontNoStretch() gives the state set with GtSetFontNoStretch().
 *
 * - GTXWC starts with `.F.` and keeps the state that GtSetFontNoStretch()
 *   gives.
 * - GTWVT does not keep this attribute and always returns `.F.`.
 * - GTSDL3 and GTGLFW always return `.F.`.
 * - GTANSI always returns `.F.`.
 *
 * $NOTES$
 * The state is one bit of the font attributes of the driver.
 * GtIsFontNoStretch() reads the attributes again at every call, so the
 * result follows GtSetFontNoStretch() at once.
 *
 * GtIsFontNoStretch() only reads the state. An argument given to it is
 * ignored.
 *
 * GtIsFontNoStretch() needs a screen driver. Without one it raises an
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
 * GtSetFontNoStretch(), GtIsFontDrawBox(), GtIsFontClearBackground(), GtGetFontSize(), GtGetFontWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsFontNoStretch()

   s_Check( 'GtIsFontNoStretch() is logical  ', ValType( lOld ), "L" )
   s_Check( 'Text terminal: .F.              ', IIF( GtIsGraphic(), .F., lOld ), .F. )
   s_Check( 'An argument is ignored          ', GtIsFontNoStretch( 1 ), lOld )

   GtSetFontNoStretch( .F. )
   s_Check( 'After GtSetFontNoStretch( .F. ) ', GtIsFontNoStretch(), .F. )

   GtSetFontNoStretch( .T. )
   s_Check( 'After GtSetFontNoStretch( .T. ) ', ValType( GtIsFontNoStretch() ), "L" )

   GtSetFontNoStretch( lOld )
   s_Check( 'State restored                  ', GtIsFontNoStretch(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
