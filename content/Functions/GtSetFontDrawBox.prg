/*
 * $DOC$
 * $NAME$
 * GtSetFontDrawBox()
 *
 * $ONELINER$
 * Set whether the driver draws the box characters itself
 *
 * $SYNTAX$
 * GtSetFontDrawBox( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` makes the driver draw the box characters and the blocks
 * itself, `.F.` takes them from the font.
 *
 * $RETURNS$
 * NIL. The previous state is not returned. Read it with GtIsFontDrawBox()
 * before the change.
 *
 * $DESCRIPTION$
 * GtSetFontDrawBox() switches one bit of the font attributes of the
 * driver. The other attributes stay as they are.
 *
 * The characters concerned are the box drawing characters from U+2500 to
 * U+257F, such as "─", "│", "┌" and "╬", and the blocks from U+2580 to
 * U+259F, such as "▀", "█", "░" and "▚". With `.T.` the driver draws their
 * lines and areas in pixels over the whole cell. Light, heavy and double
 * lines, dashes, arcs and diagonals keep their shape, and frames join
 * without gaps between the rows, also when the font has no such glyph or
 * draws it smaller than the cell. With `.F.` the driver shows the glyph of
 * the font.
 *
 * A picture given to the character with GtSetGlyph() is drawn in place of
 * both.
 *
 * - GTWVT draws the characters itself and starts with `.T.`. The whole
 *   screen is drawn again after the change when the window is open.
 *   Before the window opens the state is kept for the window to come.
 * - GTXWC draws the characters itself and starts with `.F.`. With `.F.`
 *   it shows the glyphs of its font of 9 by 18 pixels, stretched over the
 *   cell. A change draws the whole screen again at once.
 * - GTSDL3 and GTGLFW ignore the call. GtIsFontDrawBox() stays `.F.`.
 * - GTANSI ignores the call. The terminal draws the characters with its
 *   own font.
 *
 * $NOTES$
 * The characters are written as UTF-8 text, for example with DispOutAt()
 * or `?`, as any other characters.
 *
 * GtSetFontDrawBox() needs a screen driver. Without one it raises an
 * error. `lOn` that is missing or not a logical value raises argument
 * error 1102, also without a screen driver.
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
 * GtIsFontDrawBox(), GtSetFontClearBackground(), GtSetFontNoStretch(), GtSetGlyph(), GtSetFont(), GtIsGraphic()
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
   LOCAL lBackground := GtIsFontClearBackground()
   LOCAL lOn

   s_Check( 'GtSetFontDrawBox( .F. ) gives NIL', GtSetFontDrawBox( .F. ), NIL )
   s_Check( 'Box characters from the font     ', GtIsFontDrawBox(), .F. )

   GtSetFontDrawBox( .T. )
   lOn := GtIsFontDrawBox()
   s_Check( 'State is logical                 ', ValType( lOn ), "L" )
   s_Check( 'Other attributes kept            ', GtIsFontClearBackground(), lBackground )

   QOut( "┌──────┐" )
   QOut( "│ xDev │" )
   QOut( "└──────┘" )

   s_Check( 'No argument: error 1102          ', s_ErrorCode( {|| GtSetFontDrawBox() } ), 1102 )
   s_Check( 'NIL: error 1102                  ', s_ErrorCode( {|| GtSetFontDrawBox( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102               ', s_ErrorCode( {|| GtSetFontDrawBox( 1 ) } ), 1102 )
   s_Check( 'An error keeps the state         ', GtIsFontDrawBox(), lOn )

   GtSetFontDrawBox( lOld )
   s_Check( 'State restored                   ', GtIsFontDrawBox(), lOld )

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
