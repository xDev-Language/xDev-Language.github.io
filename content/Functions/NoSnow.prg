/*
 * $DOC$
 * $NAME$
 * NoSnow()
 *
 * $ONELINER$
 * Toggle snow suppression, kept for old programs and does nothing
 *
 * $SYNTAX$
 * NoSnow( lToggle ) --> NIL
 *
 * $ARGUMENTS$
 * `lToggle`: `.T.` to turn snow suppression on, `.F.` to turn it off.
 *
 * $RETURNS$
 * `NIL`.
 *
 * $DESCRIPTION$
 * Some old color display cards showed white dots, the snow, when a
 * program wrote to the screen memory directly. NoSnow() turned on a slower
 * way of writing that avoided them.
 *
 * The screen drivers of xDev have no snow. NoSnow() checks its argument
 * and then does nothing. The screen does not change, and neither `.T.`
 * nor `.F.` is remembered. There is no way to read the setting back.
 *
 * The function exists so that old programs that call it compile and run
 * without changes.
 *
 * $NOTES$
 * NoSnow() does not need a screen driver.
 *
 * `lToggle` is required. When it is missing or not a logical value,
 * NoSnow() raises argument error 1102.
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
 * IsColor(), SetColor(), SetBlink()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'NoSnow( .T. ) returns NIL       ', NoSnow( .T. ), NIL )
   s_Check( 'NoSnow( .F. ) returns NIL       ', NoSnow( .F. ), NIL )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| NoSnow() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| NoSnow( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| NoSnow( 1 ) } ), 1102 )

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
