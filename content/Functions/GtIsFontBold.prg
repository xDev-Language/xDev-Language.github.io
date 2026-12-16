/*
 * $DOC$
 * $NAME$
 * GtIsFontBold()
 *
 * $ONELINER$
 * Check whether the font of the screen is bold
 *
 * $SYNTAX$
 * GtIsFontBold() --> lBold
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the screen driver draws with a bold font, `.F.` otherwise.
 *
 * $DESCRIPTION$
 * GtIsFontBold() asks the screen driver for the weight of its font. Only
 * the bold weight gives `.T.`. A normal or a thin font gives `.F.`.
 *
 * The result is the weight the driver has now, so it shows whether an
 * earlier GtSetFontBold() worked.
 *
 * - GTWVT returns the weight set by GtSetFontBold(). It starts with
 *   `.F.`.
 * - GTXWC returns the weight of the font it has loaded. It starts with
 *   `.F.` and gives `.T.` only after the bold font was loaded.
 * - GTSDL3 and GTGLFW have one normal font and always return `.F.`.
 * - GTANSI has no font of its own and always returns `.F.`.
 *
 * $NOTES$
 * Arguments are ignored.
 *
 * GtIsFontBold() needs a screen driver. Without one it raises error 1901.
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
 * GtSetFontBold(), GtSetFont(), GtIsGraphic()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lBold := GtIsFontBold()

   s_Check( 'GtIsFontBold() is logical           ', ValType( GtIsFontBold() ), "L" )
   s_Check( 'Two calls give the same result      ', GtIsFontBold(), lBold )
   s_Check( 'An argument is ignored              ', s_ErrorCode( {|| GtIsFontBold( 1 ) } ), 0 )

   IF ! GtIsGraphic()
      s_Check( 'Text driver: never bold             ', lBold, .F. )
   ENDIF

   GtSetFontBold( .F. )
   s_Check( 'After GtSetFontBold( .F. )          ', GtIsFontBold(), .F. )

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
