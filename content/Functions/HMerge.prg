/*
 * $DOC$
 * $NAME$
 * HMerge()
 *
 * $ONELINER$
 * Merge all pairs of one hash into another hash
 *
 * $SYNTAX$
 * HMerge( hTarget, hSource, [xMode] ) --> hTarget
 *
 * $ARGUMENTS$
 * `hTarget`: the hash to merge into. It is changed in place.
 *
 * `hSource`: the hash to take the pairs from.
 *
 * `xMode`: how the pairs go into `hTarget`. It is a number from hash.ch or
 * a code block. The default is HASH_UNION.
 *
 * $RETURNS$
 * `hTarget`, the same hash, not a copy.
 *
 * $DESCRIPTION$
 * HMerge() takes all pairs of `hSource` and puts them into `hTarget` by
 * `xMode`:
 *
 * HASH_UNION: each pair is added to `hTarget`. A key that is already
 * there gets the new value and keeps its position. New keys go to the end.
 *
 * HASH_INTERSECT: only the keys of `hTarget` that are also in `hSource`
 * stay. They get the values of `hSource`. Other keys are removed.
 *
 * HASH_DIFFERENCE: a key of `hSource` that is in `hTarget` is removed from
 * it. A key of `hSource` that is not in `hTarget` is added.
 *
 * HASH_REMOVE: the keys of `hSource` are removed from `hTarget`.
 *
 * Any other number works as HASH_UNION.
 *
 * When `xMode` is a code block, it is called for each pair of `hSource`
 * with the key, the value and the position. The pair is added as by
 * HASH_UNION only when the block returns .T.
 *
 * The values are not cloned. A value that is an array or a hash is shared
 * by both hashes.
 *
 * HMerge() works as HCopy() over all pairs, with the two hashes in the
 * other order.
 *
 * $NOTES$
 * `hTarget` or `hSource` that is not a hash, or `xMode` that is not a
 * number or a code block, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * hash.ch
 *
 * $SEEALSO$
 * HCopy(), HClone(), HSet(), HDel(), HGetKeys()
 *
 * $DOCEND$
 */

#include "hash.ch"

PROCEDURE Main()

   LOCAL hSource := { "a" => 1, "b" => 2, "c" => 3 }
   LOCAL hTarget := { "b" => 20, "x" => 9 }
   LOCAL hResult
   LOCAL aKeys

   hResult := HMerge( hTarget, hSource )
   aKeys := HGetKeys( hTarget )
   s_Check( 'Union: Len()                 ', Len( aKeys ), 4 )
   s_Check( 'Union: "b" keeps position    ', aKeys[ 1 ], "b" )
   s_Check( 'Union: "b" gets new value    ', hTarget[ "b" ], 2 )
   s_Check( 'Union: "c" added at the end  ', aKeys[ 4 ], "c" )
   HSet( hResult, "z", 0 )
   s_Check( 'Returns the same hash        ', HHasKey( hTarget, "z" ), .T. )
   s_Check( 'Source unchanged             ', Len( HGetKeys( hSource ) ), 3 )

   hTarget := { "a" => 0, "x" => 0 }
   HMerge( hTarget, hSource, HASH_INTERSECT )
   aKeys := HGetKeys( hTarget )
   s_Check( 'Intersect: Len()             ', Len( aKeys ), 1 )
   s_Check( 'Intersect: value of source   ', hTarget[ "a" ], 1 )

   hTarget := { "a" => 0, "x" => 0 }
   HMerge( hTarget, hSource, HASH_DIFFERENCE )
   s_Check( 'Difference: Len()            ', Len( HGetKeys( hTarget ) ), 3 )
   s_Check( 'Difference: "a" removed      ', HHasKey( hTarget, "a" ), .F. )
   s_Check( 'Difference: "b" added        ', HHasKey( hTarget, "b" ), .T. )

   hTarget := { "a" => 0, "x" => 0 }
   HMerge( hTarget, hSource, HASH_REMOVE )
   aKeys := HGetKeys( hTarget )
   s_Check( 'Remove: Len()                ', Len( aKeys ), 1 )
   s_Check( 'Remove: "x" stays            ', aKeys[ 1 ], "x" )

   hTarget := { => }
   HMerge( hTarget, hSource, {| xKey, xValue, nPos | nPos != 2 } )
   aKeys := HGetKeys( hTarget )
   s_Check( 'Block: Len()                 ', Len( aKeys ), 2 )
   s_Check( 'Block: "b" skipped           ', HHasKey( hTarget, "b" ), .F. )

   s_Check( 'HMerge( { => }, {} ): error  ', s_ErrorCode( {|| HMerge( { => }, {} ) } ), 1102 )
   s_Check( 'HMerge() xMode "x": error    ', s_ErrorCode( {|| HMerge( { => }, hSource, "x" ) } ), 1102 )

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
