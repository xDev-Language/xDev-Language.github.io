/*
 * $DOC$
 * $NAME$
 * HGetKeyAt()
 *
 * $ONELINER$
 * Get the key at a position in a hash
 *
 * $SYNTAX$
 * HGetKeyAt( hHash, nPos ) --> xKey
 *
 * $ARGUMENTS$
 * `hHash`: the hash to read.
 *
 * `nPos`: the position of the pair, from 1 to `Len( hHash )`.
 *
 * $RETURNS$
 * The key stored at position `nPos`.
 *
 * $DESCRIPTION$
 * HGetKeyAt() returns the key of the pair at position `nPos` in `hHash`.
 * The hash is not changed.
 *
 * Positions follow the order of adding. They are not sorted. A key whose
 * value was replaced keeps its position. After HDel() the pairs behind the
 * removed one move one position down.
 *
 * The key is returned as it was first stored. A later HSet() with an equal
 * key, such as 1.0 for 1, or "a" for "A" in a hash without case, changes
 * only the value.
 *
 * A number with decimals in `nPos` is cut to its whole part, so 2.7 is
 * position 2.
 *
 * $NOTES$
 * A position below 1 or above `Len( hHash )` raises a bound error with code
 * 1187. An empty hash has no valid position.
 *
 * `hHash` that is not a hash, or `nPos` that is not a number, raises an
 * argument error.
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
 * HGetValueAt(), HGetPairAt(), HGetPos(), HDelAt(), HAAGetKeyAt(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "b" => 1, "a" => 2, 3 => 3 }
   LOCAL hCase := { => }

   s_Check( 'HGetKeyAt( hData, 1 )        ', HGetKeyAt( hData, 1 ), "b" )
   s_Check( 'HGetKeyAt( hData, 2 )        ', HGetKeyAt( hData, 2 ), "a" )
   s_Check( 'HGetKeyAt( hData, 3 )        ', HGetKeyAt( hData, 3 ), 3 )
   s_Check( 'HGetKeyAt( hData, 2.7 )      ', HGetKeyAt( hData, 2.7 ), "a" )

   HSet( hData, "b", 10 )
   s_Check( 'Replaced key keeps position  ', HGetKeyAt( hData, 1 ), "b" )

   HDel( hData, "b" )
   s_Check( 'Position 1 after HDel()      ', HGetKeyAt( hData, 1 ), "a" )

   HSetCaseMatch( hCase, .F. )
   HSet( hCase, "A", 1 )
   HSet( hCase, "a", 2 )
   s_Check( 'First stored key stays       ', HGetKeyAt( hCase, 1 ), "A" )

   s_Check( 'HGetKeyAt( hData, 0 ): error ', s_ErrorCode( {|| HGetKeyAt( hData, 0 ) } ), 1187 )
   s_Check( 'HGetKeyAt( hData, 3 ): error ', s_ErrorCode( {|| HGetKeyAt( hData, 3 ) } ), 1187 )
   s_Check( 'HGetKeyAt( hData, -1 ): error', s_ErrorCode( {|| HGetKeyAt( hData, -1 ) } ), 1187 )
   s_Check( 'HGetKeyAt( { => }, 1 ): error', s_ErrorCode( {|| HGetKeyAt( { => }, 1 ) } ), 1187 )
   s_Check( 'HGetKeyAt( {}, 1 ): error    ', s_ErrorCode( {|| HGetKeyAt( {}, 1 ) } ), 1102 )
   s_Check( 'HGetKeyAt( hData, "1" ): err ', s_ErrorCode( {|| HGetKeyAt( hData, "1" ) } ), 1102 )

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
