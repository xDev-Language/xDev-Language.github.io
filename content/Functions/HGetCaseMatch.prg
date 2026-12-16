/*
 * $DOC$
 * $NAME$
 * HGetCaseMatch()
 *
 * $ONELINER$
 * Tell if a hash compares string keys with case
 *
 * $SYNTAX$
 * HGetCaseMatch( hHash ) --> lCaseMatch
 *
 * $ARGUMENTS$
 * `hHash`: the hash to check.
 *
 * $RETURNS$
 * .T. when string keys of `hHash` are compared with case, .F. when they are
 * compared without case.
 *
 * $DESCRIPTION$
 * HGetCaseMatch() reads the case match attribute of `hHash`. The hash is
 * not changed.
 *
 * Case match is on for every new hash: a `{ => }` literal, a literal with
 * pairs and a hash made by Hash(). With case match on, "a" and "A" are two
 * keys.
 *
 * HSetCaseMatch() turns the attribute on or off. With case match off,
 * string keys are compared without case, also for UTF-8 letters, so
 * "Łódź" and "ŁÓDŹ" are the same key.
 *
 * HClone() keeps the attribute of the source. HCopy() and HMerge() do not
 * change the attribute of the target.
 *
 * $NOTES$
 * The attribute only matters for string keys. Numbers, dates and logical
 * values are compared the same way in both modes.
 *
 * `hHash` that is not a hash raises an argument error.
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
 * HSetCaseMatch(), HGetAutoAdd(), HSet(), HGet(), HHasKey(), HClone()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hEmpty := { => }
   LOCAL hData := { "a" => 1 }
   LOCAL hMade := Hash( "x", 1 )

   s_Check( 'HGetCaseMatch( { => } )      ', HGetCaseMatch( hEmpty ), .T. )
   s_Check( 'HGetCaseMatch( hData )       ', HGetCaseMatch( hData ), .T. )
   s_Check( 'HGetCaseMatch( Hash(...) )   ', HGetCaseMatch( hMade ), .T. )

   HSetCaseMatch( hData, .F. )
   s_Check( 'After HSetCaseMatch( .F. )   ', HGetCaseMatch( hData ), .F. )
   s_Check( 'HClone() keeps .F.           ', HGetCaseMatch( HClone( hData ) ), .F. )

   HSetCaseMatch( hData, .T. )
   s_Check( 'After HSetCaseMatch( .T. )   ', HGetCaseMatch( hData ), .T. )

   s_Check( 'HGetCaseMatch( {} ): error   ', s_ErrorCode( {|| HGetCaseMatch( {} ) } ), 1102 )
   s_Check( 'HGetCaseMatch(): error       ', s_ErrorCode( {|| HGetCaseMatch() } ), 1102 )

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

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
