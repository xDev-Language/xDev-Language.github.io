/*
 * $DOC$
 * $NAME$
 * HCopy()
 *
 * $ONELINER$
 * Copy key/value pairs from one hash into another hash
 *
 * $SYNTAX$
 * HCopy( hSource, hTarget, [nStart], [nCount], [xMode] ) --> hTarget
 *
 * $ARGUMENTS$
 * `hSource`: the hash to copy from.
 *
 * `hTarget`: the hash to copy into. It is changed in place.
 *
 * `nStart`: the position of the first pair of `hSource` to copy. The
 * default is 1.
 *
 * `nCount`: the number of pairs to copy. The default is all pairs up to
 * the end of `hSource`.
 *
 * `xMode`: how the pairs go into `hTarget`. It is a number from hash.ch or
 * a code block. The default is HASH_UNION.
 *
 * $RETURNS$
 * `hTarget`, the same hash, not a copy.
 *
 * $DESCRIPTION$
 * HCopy() takes the pairs from `nStart` to `nStart + nCount - 1` of
 * `hSource`. Then it puts them into `hTarget` by `xMode`:
 *
 * HASH_UNION: each pair is added to `hTarget`. A key that is already
 * there gets the new value and keeps its position. New keys go to the end.
 *
 * HASH_INTERSECT: only the keys of `hTarget` that are also among the taken
 * pairs stay. They get the values of `hSource`. Other keys are removed.
 *
 * HASH_DIFFERENCE: a taken key that is in `hTarget` is removed from it. A
 * taken key that is not in `hTarget` is added.
 *
 * HASH_REMOVE: the taken keys are removed from `hTarget`.
 *
 * Any other number works as HASH_UNION.
 *
 * When `xMode` is a code block, it is called for each pair with the key,
 * the value and the position in `hSource`. The pair is added as by
 * HASH_UNION only when the block returns .T.
 *
 * A position of 0 counts as 1. A count of 0 copies nothing. A count past
 * the end stops at the last pair.
 *
 * The values are not cloned. A value that is an array or a hash is shared
 * by both hashes.
 *
 * $NOTES$
 * The source comes first and the target second. HMerge() has the target
 * first.
 *
 * `hSource` or `hTarget` that is not a hash, `nStart` or `nCount` that is
 * not a number, or `xMode` that is not a number or a code block raises an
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
 * hash.ch
 *
 * $SEEALSO$
 * HMerge(), HClone(), HSet(), HDel(), HGetKeys()
 *
 * $DOCEND$
 */

#include "hash.ch"

PROCEDURE Main()

   LOCAL hSource := { "a" => 1, "b" => 2, "c" => 3 }
   LOCAL hTarget := { "b" => 20, "x" => 9 }
   LOCAL hResult
   LOCAL aKeys

   hResult := HCopy( hSource, hTarget )
   aKeys := HGetKeys( hTarget )
   s_Check( 'Union: Len()                 ', Len( aKeys ), 4 )
   s_Check( 'Union: "b" keeps position    ', aKeys[ 1 ], "b" )
   s_Check( 'Union: "b" gets new value    ', hTarget[ "b" ], 2 )
   s_Check( 'Union: "a" added at the end  ', aKeys[ 3 ], "a" )
   s_Check( 'Returns the same hash        ', HHasKey( hResult, "c" ), .T. )
   HSet( hResult, "z", 0 )
   s_Check( 'Change seen in hTarget       ', HHasKey( hTarget, "z" ), .T. )

   hTarget := { => }
   HCopy( hSource, hTarget, 2, 1 )
   aKeys := HGetKeys( hTarget )
   s_Check( 'nStart 2, nCount 1: Len()    ', Len( aKeys ), 1 )
   s_Check( 'nStart 2, nCount 1: key      ', aKeys[ 1 ], "b" )

   hTarget := { => }
   HCopy( hSource, hTarget, 2 )
   s_Check( 'nStart 2: Len()              ', Len( HGetKeys( hTarget ) ), 2 )

   hTarget := { "a" => 0, "x" => 0 }
   HCopy( hSource, hTarget, , , HASH_INTERSECT )
   aKeys := HGetKeys( hTarget )
   s_Check( 'Intersect: Len()             ', Len( aKeys ), 1 )
   s_Check( 'Intersect: value of source   ', hTarget[ "a" ], 1 )

   hTarget := { "a" => 0, "x" => 0 }
   HCopy( hSource, hTarget, , , HASH_DIFFERENCE )
   s_Check( 'Difference: Len()            ', Len( HGetKeys( hTarget ) ), 3 )
   s_Check( 'Difference: "a" removed      ', HHasKey( hTarget, "a" ), .F. )
   s_Check( 'Difference: "c" added        ', HHasKey( hTarget, "c" ), .T. )

   hTarget := { "a" => 0, "x" => 0 }
   HCopy( hSource, hTarget, , , HASH_REMOVE )
   aKeys := HGetKeys( hTarget )
   s_Check( 'Remove: Len()                ', Len( aKeys ), 1 )
   s_Check( 'Remove: "x" stays            ', aKeys[ 1 ], "x" )

   hTarget := { => }
   HCopy( hSource, hTarget, , , {| xKey, xValue | xValue > 1 } )
   s_Check( 'Block: Len()                 ', Len( HGetKeys( hTarget ) ), 2 )
   s_Check( 'Block: "a" skipped           ', HHasKey( hTarget, "a" ), .F. )

   s_Check( 'HCopy( {}, { => } ): error   ', s_ErrorCode( {|| HCopy( {}, { => } ) } ), 1102 )
   s_Check( 'HCopy() nStart "1": error    ', s_ErrorCode( {|| HCopy( hSource, { => }, "1" ) } ), 1102 )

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
