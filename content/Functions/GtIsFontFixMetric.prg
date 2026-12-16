/*
 * $DOC$
 * $NAME$
 * GtIsFontFixMetric()
 *
 * $ONELINER$
 * Check whether every character of the screen takes the width of a cell
 *
 * $SYNTAX$
 * GtIsFontFixMetric() --> lFixMetric
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the font attribute "fixed metric" of the screen driver is on,
 * `.F.` when it is off or the driver has no font attributes.
 *
 * $DESCRIPTION$
 * The attribute "fixed metric" says that every character is drawn in the
 * width of one cell. GtIsFontFixMetric() reads this one attribute and
 * leaves the other font attributes alone.
 *
 * - GTWVT returns the attribute set by GtSetFontFixMetric(). It starts
 *   with `.F.`. The driver draws every cell on its own anyway, so the
 *   attribute does not change the screen.
 * - GTXWC, GTSDL3 and GTGLFW always draw in fixed cells and always
 *   return `.T.`.
 * - GTANSI has no font attributes and always returns `.F.`.
 *
 * $NOTES$
 * Arguments are ignored.
 *
 * GtIsFontFixMetric() needs a screen driver. Without one it raises error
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
 * GtSetFontFixMetric(), GtSetFont(), GtGetFontWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lFixMetric := GtIsFontFixMetric()

   s_Check( 'GtIsFontFixMetric() is logical      ', ValType( GtIsFontFixMetric() ), "L" )
   s_Check( 'Two calls give the same result      ', GtIsFontFixMetric(), lFixMetric )
   s_Check( 'An argument is ignored              ', s_ErrorCode( {|| GtIsFontFixMetric( 1 ) } ), 0 )

   IF GtIsGraphic()
      GtSetFontFixMetric( .T. )
      s_Check( 'Graphic driver: on after .T.        ', GtIsFontFixMetric(), .T. )
   ELSE
      s_Check( 'Text driver: always off             ', lFixMetric, .F. )
   ENDIF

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
