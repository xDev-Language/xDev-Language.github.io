/*
 * $DOC$
 * $NAME$
 * HEval()
 *
 * $ONELINER$
 * Evaluate a code block for each pair of a hash
 *
 * $SYNTAX$
 * HEval( hHash, bBlock, [nStart], [nCount] ) --> hHash
 *
 * $ARGUMENTS$
 * `hHash`: the hash to walk through.
 *
 * `bBlock`: the code block to call for each pair.
 *
 * `nStart`: the position of the first pair. The default is 1.
 *
 * `nCount`: the number of pairs. The default is all pairs up to the end of
 * the hash.
 *
 * $RETURNS$
 * `hHash`, the same hash, not a copy.
 *
 * $DESCRIPTION$
 * HEval() calls `bBlock` once for each pair, in the order of the keys. The
 * block gets three parameters: the key, the value and the position of the
 * pair. The value the block returns is ignored.
 *
 * The block gets a copy of the key and of the value. Assigning to these
 * parameters does not change the hash. To change a value, use HSet() in
 * the block. A value that is an array or a hash is shared, so changing its
 * elements changes the hash.
 *
 * The length of the hash is read again before each pair. When the block
 * removes pairs, HEval() stops at the new end.
 *
 * A position of 0 counts as 1. A count of 0 calls the block for no pair. A
 * count past the end stops at the last pair.
 *
 * $NOTES$
 * `hHash` that is not a hash, `bBlock` that is not a code block, or
 * `nStart` or `nCount` that is not a number raises an argument error.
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
 * HScan(), HGetKeys(), HGetValues(), HSet(), AEval()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => 2, "c" => 3, "d" => 4 }
   LOCAL nSum := 0
   LOCAL cKeys := ""
   LOCAL nCalls := 0
   LOCAL hResult

   HEval( hData, {| xKey, xValue | nSum += xValue } )
   s_Check( 'Sum of all values            ', nSum, 10 )

   HEval( hData, {| xKey | cKeys += xKey } )
   s_Check( 'Keys in order                ', cKeys, "abcd" )

   cKeys := ""
   HEval( hData, {| xKey, xValue, nPos | cKeys += Str( nPos, 1 ) } )
   s_Check( 'Positions                    ', cKeys, "1234" )

   nSum := 0
   HEval( hData, {| xKey, xValue | nSum += xValue }, 2 )
   s_Check( 'nStart 2                     ', nSum, 9 )

   nSum := 0
   HEval( hData, {| xKey, xValue | nSum += xValue }, 2, 2 )
   s_Check( 'nStart 2, nCount 2           ', nSum, 5 )

   HEval( hData, {|| nCalls++ }, 1, 0 )
   s_Check( 'nCount 0 calls nothing       ', nCalls, 0 )

   HEval( hData, {| xKey, xValue | HSet( hData, xKey, xValue * 10 ) } )
   s_Check( 'HSet() in the block          ', hData[ "c" ], 30 )

   HEval( hData, {| xKey, xValue | xValue := 0 } )
   s_Check( 'Parameter change is local    ', hData[ "a" ], 10 )

   hResult := HEval( hData, {|| NIL } )
   HSet( hResult, "e", 5 )
   s_Check( 'Returns the same hash        ', HHasKey( hData, "e" ), .T. )

   s_Check( 'HEval( {}, {|| NIL } ): error', s_ErrorCode( {|| HEval( {}, {|| NIL } ) } ), 1102 )
   s_Check( 'HEval( hData, 1 ): error     ', s_ErrorCode( {|| HEval( hData, 1 ) } ), 1102 )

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
