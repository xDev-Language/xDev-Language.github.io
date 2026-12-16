/*
 * $DOC$
 * $NAME$
 * HHasKey()
 *
 * $ONELINER$
 * Check if a key is in a hash
 *
 * $SYNTAX$
 * HHasKey( hHash, xKey ) --> lExists
 *
 * $ARGUMENTS$
 * `hHash`: the hash to search.
 *
 * `xKey`: the key to look for. It can be a string, a number, a date or a
 * logical value.
 *
 * $RETURNS$
 * .T. when `xKey` is in `hHash`, otherwise .F.
 *
 * $DESCRIPTION$
 * HHasKey() only looks for the key. The hash is not changed, and a key that
 * holds NIL still counts as present.
 *
 * A number key is compared by value, so 1 and 1.0 are the same key.
 *
 * A new hash is case sensitive, so "a" and "A" are two keys. After
 * `HSetCaseMatch( hHash, .F. )` string keys are compared without case, also
 * for UTF-8 letters.
 *
 * $NOTES$
 * HHasKey() is a safe check before HGet(), which raises an error for a
 * missing key.
 *
 * `hHash` that is not a hash, or `xKey` of another type, raises an argument
 * error.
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
 * HGet(), HSet(), HDel(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "n" => NIL, 2 => "two", .T. => "yes" }

   s_Check( 'HHasKey( hData, "a" )        ', HHasKey( hData, "a" ), .T. )
   s_Check( 'HHasKey( hData, "A" )        ', HHasKey( hData, "A" ), .F. )
   s_Check( 'HHasKey( hData, "x" )        ', HHasKey( hData, "x" ), .F. )
   s_Check( 'HHasKey( hData, "n" )        ', HHasKey( hData, "n" ), .T. )
   s_Check( 'HHasKey( hData, 2 )          ', HHasKey( hData, 2 ), .T. )
   s_Check( 'HHasKey( hData, 2.0 )        ', HHasKey( hData, 2.0 ), .T. )
   s_Check( 'HHasKey( hData, "2" )        ', HHasKey( hData, "2" ), .F. )
   s_Check( 'HHasKey( hData, .T. )        ', HHasKey( hData, .T. ), .T. )
   s_Check( 'HHasKey( { => }, "a" )       ', HHasKey( { => }, "a" ), .F. )
   s_Check( 'HHasKey( 1, "a" ): error     ', s_ErrorCode( {|| HHasKey( 1, "a" ) } ), 1102 )
   s_Check( 'HHasKey( hData, {} ): error  ', s_ErrorCode( {|| HHasKey( hData, {} ) } ), 1102 )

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
