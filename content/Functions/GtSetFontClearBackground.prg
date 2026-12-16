/*
 * $DOC$
 * $NAME$
 * GtSetFontClearBackground()
 *
 * $ONELINER$
 * Set whether the background of a cell is cleared before its character
 *
 * $SYNTAX$
 * GtSetFontClearBackground( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` fills the background of a cell before its character is
 * drawn, `.F.` draws the character over what the cell already shows.
 *
 * $RETURNS$
 * NIL. The previous state is not returned. Read it with
 * GtIsFontClearBackground() before the change.
 *
 * $DESCRIPTION$
 * GtSetFontClearBackground() switches one bit of the font attributes of
 * the driver. The other attributes stay as they are.
 *
 * Only GTXWC draws differently after the change:
 *
 * - GTXWC starts with `.T.` and fills every cell that it draws with the
 *   background color of the cell first. With `.F.` it draws only the
 *   pixels of the glyph. The pixels around them keep what the cell showed
 *   before, also when the background color changed. A space and U+00A0
 *   draw nothing, so the character that was there stays visible. A
 *   picture of GtSetGlyph() still fills the whole cell. A change draws the
 *   whole screen again at once.
 * - GTWVT keeps and returns the bit, but it fills the background of every
 *   cell in any case, so the screen looks the same. When the window is
 *   open the whole screen is drawn again.
 * - GTSDL3 and GTGLFW ignore the call. GtIsFontClearBackground() stays
 *   `.T.`.
 * - GTANSI ignores the call. GtIsFontClearBackground() stays `.F.`.
 *
 * $NOTES$
 * Leave the attribute on in GTXWC unless the program itself draws the
 * background of every cell it changes.
 *
 * GtSetFontClearBackground() needs a screen driver. Without one it raises
 * an error. `lOn` that is missing or not a logical value raises argument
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
 * GtIsFontClearBackground(), GtSetFontDrawBox(), GtSetFontNoStretch(), GtSetGlyph(), GtIsGraphic()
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
   LOCAL lBox := GtIsFontDrawBox()
   LOCAL lOn

   s_Check( 'GtSetFontClearBackground( .T. ) gives NIL', GtSetFontClearBackground( .T. ), NIL )
   s_Check( 'On in a graphic driver                   ', GtIsFontClearBackground(), GtIsGraphic() )
   s_Check( 'Other attributes kept                    ', GtIsFontDrawBox(), lBox )

   GtSetFontClearBackground( .F. )
   lOn := GtIsFontClearBackground()
   s_Check( 'After .F.: still logical                 ', ValType( lOn ), "L" )

   s_Check( 'No argument: error 1102                  ', s_ErrorCode( {|| GtSetFontClearBackground() } ), 1102 )
   s_Check( 'NIL: error 1102                          ', s_ErrorCode( {|| GtSetFontClearBackground( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102                       ', s_ErrorCode( {|| GtSetFontClearBackground( 1 ) } ), 1102 )
   s_Check( 'An error keeps the state                 ', GtIsFontClearBackground(), lOn )

   GtSetFontClearBackground( lOld )
   s_Check( 'State restored                           ', GtIsFontClearBackground(), lOld )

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
