/*
 * $DOC$
 * $NAME$
 * GtSetFontFixMetric()
 *
 * $ONELINER$
 * Switch the font attribute "fixed metric" of the screen on or off
 *
 * $SYNTAX$
 * GtSetFontFixMetric( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` switches the attribute on, `.F.` switches it off.
 *
 * $RETURNS$
 * NIL. The previous setting is not returned. GtIsFontFixMetric() reads
 * it before the call.
 *
 * $DESCRIPTION$
 * The attribute "fixed metric" says that every character is drawn in the
 * width of one cell. GtSetFontFixMetric() reads the font attributes of
 * the driver, changes only this one and gives them back. The other
 * attributes stay as they were.
 *
 * The driver takes the attribute at once. The font is not made again and
 * GtSetFont() is not needed.
 *
 * - GTWVT keeps the attribute and draws the screen again. It draws every
 *   cell on its own anyway, so the screen looks the same.
 * - GTXWC always draws in fixed cells. It keeps the attribute on and
 *   ignores `.F.`.
 * - GTSDL3 and GTGLFW always draw in fixed cells and ignore the call.
 * - GTANSI has no font attributes and ignores the call.
 *
 * GtIsFontFixMetric() shows whether the driver took the setting.
 *
 * $NOTES$
 * `lOn` that is missing or not a logical value raises argument error
 * 1102. The check comes first, so it is made also without a screen.
 *
 * GtSetFontFixMetric() needs a screen driver. Without one it raises error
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
 * GtIsFontFixMetric(), GtSetFont(), GtGetFontWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lFixMetric := GtIsFontFixMetric()

   s_Check( 'GtSetFontFixMetric( .T. ) NIL       ', GtSetFontFixMetric( .T. ), NIL )

   IF GtIsGraphic()
      s_Check( 'Graphic driver: on after .T.        ', GtIsFontFixMetric(), .T. )
   ELSE
      s_Check( 'Text driver: still off              ', GtIsFontFixMetric(), .F. )
   ENDIF

   s_Check( 'GtSetFontFixMetric( .F. ) NIL       ', GtSetFontFixMetric( .F. ), NIL )
   s_Check( 'GtIsFontFixMetric() after .F.       ', ValType( GtIsFontFixMetric() ), "L" )

   s_Check( 'GtSetFontFixMetric(): error 1102    ', s_ErrorCode( {|| GtSetFontFixMetric() } ), 1102 )
   s_Check( 'GtSetFontFixMetric( NIL ): 1102     ', s_ErrorCode( {|| GtSetFontFixMetric( NIL ) } ), 1102 )
   s_Check( 'GtSetFontFixMetric( 1 ): 1102       ', s_ErrorCode( {|| GtSetFontFixMetric( 1 ) } ), 1102 )
   s_Check( 'GtSetFontFixMetric( "Y" ): 1102     ', s_ErrorCode( {|| GtSetFontFixMetric( "Y" ) } ), 1102 )

   GtSetFontFixMetric( lFixMetric )
   s_Check( 'Original attribute restored         ', GtIsFontFixMetric(), lFixMetric )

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
