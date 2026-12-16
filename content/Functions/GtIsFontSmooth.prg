/*
 * $DOC$
 * $NAME$
 * GtIsFontSmooth()
 *
 * $ONELINER$
 * Check whether the edges of the screen font are smoothed
 *
 * $SYNTAX$
 * GtIsFontSmooth() --> lSmooth
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the screen driver draws its font with smoothed edges, `.F.`
 * otherwise.
 *
 * $DESCRIPTION$
 * GtIsFontSmooth() asks the screen driver for the quality of its font.
 * Only the high quality, the one GtSetFontSmooth( .T. ) sets, gives
 * `.T.`. The normal and the draft quality give `.F.`.
 *
 * - GTWVT returns the quality set by GtSetFontSmooth(). It starts with
 *   the normal quality of the system and returns `.F.` for it.
 * - GTXWC, GTSDL3 and GTGLFW draw a bitmap font of fixed size and always
 *   return `.F.`.
 * - GTANSI has no font of its own and always returns `.F.`.
 *
 * $NOTES$
 * On GTWVT `.F.` does not mean that the edges are sharp. With the normal
 * quality Windows decides itself whether it smooths the font.
 *
 * Arguments are ignored.
 *
 * GtIsFontSmooth() needs a screen driver. Without one it raises error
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
 * GtSetFontSmooth(), GtSetFont(), GtIsGraphic()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lSmooth := GtIsFontSmooth()

   s_Check( 'GtIsFontSmooth() is logical         ', ValType( GtIsFontSmooth() ), "L" )
   s_Check( 'Two calls give the same result      ', GtIsFontSmooth(), lSmooth )
   s_Check( 'An argument is ignored              ', s_ErrorCode( {|| GtIsFontSmooth( 1 ) } ), 0 )

   IF ! GtIsGraphic()
      s_Check( 'Text driver: never smoothed         ', lSmooth, .F. )
   ENDIF

   IF lSmooth
      GtSetFontSmooth( .F. )
      s_Check( 'After GtSetFontSmooth( .F. )        ', GtIsFontSmooth(), .F. )
      GtSetFontSmooth( .T. )
   ENDIF

   s_Check( 'Original quality kept               ', GtIsFontSmooth(), lSmooth )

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
