/*
 * $DOC$
 * $NAME$
 * Throw()
 *
 * $ONELINER$
 * Raise an Error object of the program as a runtime error
 *
 * $SYNTAX$
 * Throw( oError ) --> xResult
 *
 * $ARGUMENTS$
 * `oError`: an Error object, usually made by ErrorNew().
 *
 * $RETURNS$
 * The substitute value of the error block, or NIL after the default
 * action. In every other case Throw() does not return.
 *
 * $DESCRIPTION$
 * Throw() raises `oError` in the same way as the runtime raises its own
 * errors. The code block of ErrorBlock() receives the very same object,
 * not a copy, so cargo and the other variables keep their values. The
 * error takes subSystem, subCode, genCode, severity, description,
 * operation, canDefault and canSubstitute from `oError`.
 *
 * What happens next depends on the error block:
 *
 * - The block calls Break( oError ). Control goes to RECOVER of the nearest
 *   BEGIN SEQUENCE, and RECOVER USING receives the object.
 * - The block returns a value and oError:canSubstitute is .T. Throw()
 *   returns this value and the program goes on.
 * - The block returns .F. and oError:canDefault is .T. Throw() returns
 *   NIL and the program goes on.
 *
 * In every other case the program ends and the runtime writes the error,
 * such as "Error APP/7  The file is damaged: LOAD", and the chain of calls
 * to the standard error output. This also happens without an error block
 * of the program.
 *
 * Throw() and Break() differ. Break( oError ) goes straight to RECOVER and
 * the error block never sees the object. Throw( oError ) goes through the
 * error block, as a runtime error does. RECOVER catches only a Break(), so
 * Throw() reaches RECOVER only through an error block that calls Break().
 *
 * $NOTES$
 * Throw() inside the error block ends the program, as every error there
 * does. The report then says "(error in handler)".
 *
 * `oError` that is missing or not an Error object raises argument error
 * 1102.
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
 * ErrorNew(), ErrorBlock(), Break(), BEGIN SEQUENCE
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oError := ErrorNew( "APP", 0, 7, "LOAD", "The file is damaged" )
   LOCAL oCaught
   LOCAL bPrevious
   LOCAL xResult

   oError:cargo := "data.dbf"

   // The usual way: the block passes the object to RECOVER
   bPrevious := ErrorBlock( {| e | Break( e ) } )
   BEGIN SEQUENCE
      Throw( oError )
   RECOVER USING oCaught
   ENDSEQUENCE
   ErrorBlock( bPrevious )
   s_Check( 'RECOVER gets the same object   ', oCaught == oError, .T. )
   s_Check( 'oCaught:cargo                  ', oCaught:cargo, "data.dbf" )
   s_Check( 'oCaught:subCode                ', oCaught:subCode, 7 )

   // A substitute value becomes the result of Throw()
   oError:canSubstitute := .T.
   bPrevious := ErrorBlock( {| e | "fallback" } )
   xResult := Throw( oError )
   ErrorBlock( bPrevious )
   s_Check( 'Throw() returns the substitute ', xResult, "fallback" )

   // .F. from the block with canDefault: Throw() returns NIL
   oError:canSubstitute := .F.
   oError:canDefault := .T.
   bPrevious := ErrorBlock( {| e | .F. } )
   xResult := Throw( oError )
   ErrorBlock( bPrevious )
   s_Check( 'The default action gives NIL   ', ValType( xResult ), "U" )

   s_Check( 'Throw( "text" ): expected error', s_ErrorCode( {|| Throw( "text" ) } ), 1102 )
   s_Check( 'Throw(): expected error        ', s_ErrorCode( {|| Throw() } ), 1102 )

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
