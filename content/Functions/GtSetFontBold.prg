/*
 * $DOC$
 * $NAME$
 * GtSetFontBold()
 *
 * $ONELINER$
 * Switch the bold font of the screen on or off
 *
 * $SYNTAX$
 * GtSetFontBold( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` asks for the bold weight, `.F.` for the normal weight.
 *
 * $RETURNS$
 * NIL. The previous weight is not returned. GtIsFontBold() reads it
 * before the call.
 *
 * $DESCRIPTION$
 * GtSetFontBold() gives the screen driver the new weight and then sets the
 * font size again to the size it has now. So the driver makes the font
 * again at once, and the whole screen is drawn with the new weight. The
 * program does not have to call GtSetFont().
 *
 * The weight stays when GtSetFont() changes the font later.
 *
 * - GTWVT makes the font again with the new weight. The size of a cell
 *   can change with the font, and the window takes the new size with
 *   the same rows and columns.
 * - GTXWC loads the font of the same family with the new weight in its
 *   size of 9 by 18 pixels. When the system does not have that font, the
 *   font stays as it was.
 * - GTSDL3 and GTGLFW have one normal font and keep it.
 * - GTANSI keeps the font of the terminal.
 *
 * GtIsFontBold() shows whether the driver took the new weight.
 *
 * $NOTES$
 * `lOn` that is missing or not a logical value raises argument error
 * 1102. The check comes first, so it is made also without a screen.
 *
 * GtSetFontBold() needs a screen driver. Without one it raises error
 * 1901.
 *
 * On a scaled display GTWVT sets the size again in logical pixels, so
 * the height of a cell can change by a pixel.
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
 * GtIsFontBold(), GtSetFont(), GtGetFontSize(), GtGetFontWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lBold := GtIsFontBold()

   s_Check( 'GtSetFontBold( .T. ) returns NIL    ', GtSetFontBold( .T. ), NIL )
   s_Check( 'GtIsFontBold() after .T. is logical ', ValType( GtIsFontBold() ), "L" )

   IF ! GtIsGraphic()
      s_Check( 'Text driver keeps its font          ', GtIsFontBold(), .F. )
   ENDIF

   s_Check( 'GtSetFontBold( .F. ) returns NIL    ', GtSetFontBold( .F. ), NIL )
   s_Check( 'GtIsFontBold() after .F.            ', GtIsFontBold(), .F. )

   s_Check( 'GtSetFontBold(): error 1102         ', s_ErrorCode( {|| GtSetFontBold() } ), 1102 )
   s_Check( 'GtSetFontBold( NIL ): error 1102    ', s_ErrorCode( {|| GtSetFontBold( NIL ) } ), 1102 )
   s_Check( 'GtSetFontBold( 1 ): error 1102      ', s_ErrorCode( {|| GtSetFontBold( 1 ) } ), 1102 )
   s_Check( 'GtSetFontBold( "Y" ): error 1102    ', s_ErrorCode( {|| GtSetFontBold( "Y" ) } ), 1102 )

   GtSetFontBold( lBold )
   s_Check( 'Original weight restored            ', GtIsFontBold(), lBold )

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
