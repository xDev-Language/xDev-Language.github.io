/*
 * $DOC$
 * $NAME$
 * HGetPos()
 *
 * $ONELINER$
 * Get the position of a key in a hash
 *
 * $SYNTAX$
 * HGetPos( hHash, xKey ) --> nPos
 *
 * $ARGUMENTS$
 * `hHash`: the hash to search.
 *
 * `xKey`: the key. It can be a string, a number, a date or a logical value.
 *
 * $RETURNS$
 * The position of `xKey`, from 1 to `Len( hHash )`, or 0 when the key is
 * not in the hash.
 *
 * $DESCRIPTION$
 * HGetPos() looks for `xKey` in `hHash` and returns its position. The hash
 * is not changed. The position can be passed to HGetKeyAt(), HGetValueAt(),
 * HSetValueAt() and HGetPairAt().
 *
 * Positions follow the order of adding. They are not sorted. A key whose
 * value was replaced keeps its position. After HDel() the pairs behind the
 * removed one move one position down.
 *
 * A number key is compared by value, so 1 and 1.0 are the same key.
 *
 * A new hash is case sensitive, so "a" and "A" are two keys. After
 * `HSetCaseMatch( hHash, .F. )` string keys are compared without case, also
 * for UTF-8 letters.
 *
 * $NOTES$
 * A missing key is not an error. It gives 0.
 *
 * `hHash` that is not a hash, or `xKey` of another type, raises an argument
 * error. An omitted `xKey` or NIL also raises an argument error.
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
 * HGetKeyAt(), HGetValueAt(), HSetValueAt(), HGetPairAt(), HDelAt(), HAAGetPos(), HHasKey(), HScan()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "b" => 1, "a" => 2, 3 => 3, .T. => 4 }
   LOCAL hCase := { "Key" => 1 }

   s_Check( 'HGetPos( hData, "b" )        ', HGetPos( hData, "b" ), 1 )
   s_Check( 'HGetPos( hData, "a" )        ', HGetPos( hData, "a" ), 2 )
   s_Check( 'HGetPos( hData, 3 )          ', HGetPos( hData, 3 ), 3 )
   s_Check( 'HGetPos( hData, 3.0 )        ', HGetPos( hData, 3.0 ), 3 )
   s_Check( 'HGetPos( hData, .T. )        ', HGetPos( hData, .T. ), 4 )
   s_Check( 'HGetPos( hData, "A" )        ', HGetPos( hData, "A" ), 0 )
   s_Check( 'HGetPos( hData, "x" )        ', HGetPos( hData, "x" ), 0 )
   s_Check( 'HGetPos( { => }, "a" )       ', HGetPos( { => }, "a" ), 0 )

   HSet( hData, "b", 10 )
   s_Check( 'Replaced key keeps position  ', HGetPos( hData, "b" ), 1 )

   HDel( hData, "b" )
   s_Check( 'HGetPos( hData, "a" ) after  ', HGetPos( hData, "a" ), 1 )
   s_Check( 'HGetPos( hData, "b" ) after  ', HGetPos( hData, "b" ), 0 )

   HSetCaseMatch( hCase, .F. )
   s_Check( 'Without case: "KEY"          ', HGetPos( hCase, "KEY" ), 1 )

   s_Check( 'HGetPos( {}, "a" ): error    ', s_ErrorCode( {|| HGetPos( {}, "a" ) } ), 1102 )
   s_Check( 'HGetPos( hData, {} ): error  ', s_ErrorCode( {|| HGetPos( hData, {} ) } ), 1102 )
   s_Check( 'HGetPos( hData, NIL ): error ', s_ErrorCode( {|| HGetPos( hData, NIL ) } ), 1102 )
   s_Check( 'HGetPos( hData ): error      ', s_ErrorCode( {|| HGetPos( hData ) } ), 1102 )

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
