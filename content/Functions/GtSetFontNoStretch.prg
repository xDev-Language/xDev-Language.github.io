/*
 * $DOC$
 * $NAME$
 * GtSetFontNoStretch()
 *
 * $ONELINER$
 * Set whether the glyphs keep their own size in a larger cell
 *
 * $SYNTAX$
 * GtSetFontNoStretch( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` draws the glyphs of the font in their own size, `.F.`
 * stretches them over the cell.
 *
 * $RETURNS$
 * NIL. The previous state is not returned. Read it with
 * GtIsFontNoStretch() before the change.
 *
 * $DESCRIPTION$
 * GtSetFontNoStretch() switches one bit of the font attributes of the
 * driver. The other attributes stay as they are.
 *
 * Only GTXWC uses the attribute. Its font has glyphs of 9 by 18 pixels.
 * When the cell has another size, for example after GtSetFont( NIL, 28 )
 * or when a new size of the window changes the size of the cell, the
 * driver normally stretches every glyph over the whole cell. With `.T.`
 * the glyph is drawn in its own size from the upper left corner of the
 * cell. A larger cell shows the background around it, a smaller cell
 * cuts the glyph at its edges. With a cell of 9 by 18 pixels nothing
 * changes on the screen.
 *
 * Two kinds of characters fill the cell in any case: the box characters
 * and blocks that the driver draws itself after GtSetFontDrawBox( .T. ),
 * and the pictures of GtSetGlyph().
 *
 * - GTXWC starts with `.F.`. A change draws the whole screen again at
 *   once.
 * - GTWVT does not keep the attribute. The call changes nothing and
 *   GtIsFontNoStretch() stays `.F.`.
 * - GTSDL3 and GTGLFW ignore the call. GtIsFontNoStretch() stays `.F.`.
 * - GTANSI ignores the call. GtIsFontNoStretch() stays `.F.`.
 *
 * $NOTES$
 * GtGetFontWidth() and GtGetFontSize() give the size of the cell, not the
 * size of the glyph.
 *
 * GtSetFontNoStretch() needs a screen driver. Without one it raises an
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
 * GtIsFontNoStretch(), GtSetFontDrawBox(), GtSetFontClearBackground(), GtSetFont(), GtGetFontSize(), GtGetFontWidth(), GtSetGlyph()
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
   LOCAL lBox := GtIsFontDrawBox()
   LOCAL lOn

   s_Check( 'GtSetFontNoStretch( .F. ) gives NIL', GtSetFontNoStretch( .F. ), NIL )
   s_Check( 'Glyphs stretched                   ', GtIsFontNoStretch(), .F. )

   GtSetFontNoStretch( .T. )
   lOn := GtIsFontNoStretch()
   s_Check( 'State is logical                   ', ValType( lOn ), "L" )
   s_Check( 'Other attributes kept              ', GtIsFontDrawBox(), lBox )

   s_Check( 'No argument: error 1102            ', s_ErrorCode( {|| GtSetFontNoStretch() } ), 1102 )
   s_Check( 'NIL: error 1102                    ', s_ErrorCode( {|| GtSetFontNoStretch( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102                 ', s_ErrorCode( {|| GtSetFontNoStretch( 1 ) } ), 1102 )
   s_Check( 'An error keeps the state           ', GtIsFontNoStretch(), lOn )

   GtSetFontNoStretch( lOld )
   s_Check( 'State restored                     ', GtIsFontNoStretch(), lOld )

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
