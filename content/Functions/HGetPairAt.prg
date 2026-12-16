/*
 * $DOC$
 * $NAME$
 * HGetPairAt()
 *
 * $ONELINER$
 * Get the key and the value at a position in a hash
 *
 * $SYNTAX$
 * HGetPairAt( hHash, nPos ) --> { xKey, xValue }
 *
 * $ARGUMENTS$
 * `hHash`: the hash to read.
 *
 * `nPos`: the position of the pair, from 1 to `Len( hHash )`.
 *
 * $RETURNS$
 * A new array of two elements. The first element is the key, the second
 * element is the value stored at position `nPos`.
 *
 * $DESCRIPTION$
 * HGetPairAt() returns the pair at position `nPos` in `hHash` as one array.
 * It gives the same key as HGetKeyAt() and the same value as HGetValueAt().
 * The hash is not changed.
 *
 * Positions follow the order of adding. They are not sorted. A key whose
 * value was replaced keeps its position. After HDel() the pairs behind the
 * removed one move one position down.
 *
 * The array is new on every call. Changing its elements does not change
 * the hash. A value that is an array or a hash is not copied, so the array
 * and the hash share it.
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
 * HGetKeyAt(), HGetValueAt(), HGetPos(), HGetKeys(), HGetValues()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "b" => 1, "a" => "two", 3 => .T. }
   LOCAL aPair := HGetPairAt( hData, 2 )

   s_Check( 'ValType( HGetPairAt() )      ', ValType( aPair ), "A" )
   s_Check( 'Len( HGetPairAt() )          ', Len( aPair ), 2 )
   s_Check( 'HGetPairAt( hData, 2 )[ 1 ]  ', aPair[ 1 ], "a" )
   s_Check( 'HGetPairAt( hData, 2 )[ 2 ]  ', aPair[ 2 ], "two" )
   s_Check( 'HGetPairAt( hData, 3 )[ 1 ]  ', HGetPairAt( hData, 3 )[ 1 ], 3 )
   s_Check( 'HGetPairAt( hData, 3 )[ 2 ]  ', HGetPairAt( hData, 3 )[ 2 ], .T. )
   s_Check( 'HGetPairAt( hData, 1.5 )[ 1 ]', HGetPairAt( hData, 1.5 )[ 1 ], "b" )

   aPair[ 2 ] := "changed"
   s_Check( 'Hash unchanged by the array  ', hData[ "a" ], "two" )

   HDel( hData, "b" )
   s_Check( 'Position 1 after HDel()      ', HGetPairAt( hData, 1 )[ 1 ], "a" )

   s_Check( 'HGetPairAt( hData, 0 ): error', s_ErrorCode( {|| HGetPairAt( hData, 0 ) } ), 1187 )
   s_Check( 'HGetPairAt( hData, 3 ): error', s_ErrorCode( {|| HGetPairAt( hData, 3 ) } ), 1187 )
   s_Check( 'HGetPairAt( { => }, 1 ): err ', s_ErrorCode( {|| HGetPairAt( { => }, 1 ) } ), 1187 )
   s_Check( 'HGetPairAt( {}, 1 ): error   ', s_ErrorCode( {|| HGetPairAt( {}, 1 ) } ), 1102 )
   s_Check( 'HGetPairAt( hData ): error   ', s_ErrorCode( {|| HGetPairAt( hData ) } ), 1102 )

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
