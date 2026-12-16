/*
 * $DOC$
 * $NAME$
 * GtSetFontSmooth()
 *
 * $ONELINER$
 * Switch the smoothing of the screen font on or off
 *
 * $SYNTAX$
 * GtSetFontSmooth( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` asks for a font with smoothed edges (high quality), `.F.`
 * for a font of draft quality.
 *
 * $RETURNS$
 * NIL. The previous setting is not returned. GtIsFontSmooth() reads it
 * before the call.
 *
 * $DESCRIPTION$
 * GtSetFontSmooth() gives the screen driver the new quality and then sets
 * the font size again to the size it has now. So the driver makes the
 * font again at once, and the whole screen is drawn with it. The program
 * does not have to call GtSetFont().
 *
 * The quality stays when GtSetFont() changes the font later.
 *
 * - GTWVT makes the font again with the new quality. The size of a cell
 *   can change with the font, and the window takes the new size with
 *   the same rows and columns.
 * - GTXWC, GTSDL3 and GTGLFW draw a bitmap font of fixed size and keep
 *   it.
 * - GTANSI keeps the font of the terminal.
 *
 * GtIsFontSmooth() shows whether the driver took the new quality.
 *
 * $NOTES$
 * GTWVT starts with the normal quality of the system, for which
 * GtIsFontSmooth() returns `.F.`. GtSetFontSmooth( .F. ) sets the draft
 * quality, not the normal one, so the first quality cannot be set back.
 *
 * `lOn` that is missing or not a logical value raises argument error
 * 1102. The check comes first, so it is made also without a screen.
 *
 * GtSetFontSmooth() needs a screen driver. Without one it raises error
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
 * GtIsFontSmooth(), GtSetFont(), GtGetFontSize(), GtGetFontWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lSmooth := GtIsFontSmooth()

   s_Check( 'GtSetFontSmooth( .T. ) returns NIL  ', GtSetFontSmooth( .T. ), NIL )
   s_Check( 'GtIsFontSmooth() after .T. logical  ', ValType( GtIsFontSmooth() ), "L" )

   IF ! GtIsGraphic()
      s_Check( 'Text driver keeps its font          ', GtIsFontSmooth(), .F. )
   ENDIF

   s_Check( 'GtSetFontSmooth( .F. ) returns NIL  ', GtSetFontSmooth( .F. ), NIL )
   s_Check( 'GtIsFontSmooth() after .F.          ', GtIsFontSmooth(), .F. )

   s_Check( 'GtSetFontSmooth(): error 1102       ', s_ErrorCode( {|| GtSetFontSmooth() } ), 1102 )
   s_Check( 'GtSetFontSmooth( NIL ): error 1102  ', s_ErrorCode( {|| GtSetFontSmooth( NIL ) } ), 1102 )
   s_Check( 'GtSetFontSmooth( 1 ): error 1102    ', s_ErrorCode( {|| GtSetFontSmooth( 1 ) } ), 1102 )
   s_Check( 'GtSetFontSmooth( "Y" ): error 1102  ', s_ErrorCode( {|| GtSetFontSmooth( "Y" ) } ), 1102 )

   GtSetFontSmooth( lSmooth )
   s_Check( 'Original setting restored           ', GtIsFontSmooth(), lSmooth )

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
