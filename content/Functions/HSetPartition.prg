/*
 * $DOC$
 * $NAME$
 * HSetPartition()
 *
 * $ONELINER$
 * Partition a hash, accepted but has no effect
 *
 * $SYNTAX$
 * HSetPartition( hHash, [nPageSize], [nLevel] ) --> NIL
 *
 * $ARGUMENTS$
 * `hHash`: the hash.
 *
 * `nPageSize`: accepted for compatibility. It is not used.
 *
 * `nLevel`: accepted for compatibility. It is not used.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * An xDev hash is never partitioned. It has one lookup table that grows by
 * itself as pairs are added, so a large hash needs no setup.
 *
 * HSetPartition() checks that `hHash` is a hash and does nothing else. The
 * pairs, their order, the case match and AutoAdd attributes stay as they
 * were. HGetPartition() still returns .F. after the call.
 *
 * Code that calls HSetPartition() keeps working without changes.
 *
 * $NOTES$
 * `hHash` that is not a hash raises an argument error. `nPageSize` and
 * `nLevel` are not checked, so a missing value or a value of another type
 * raises no error.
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
 * HGetPartition(), HSetCaseMatch(), HSetAutoAdd()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => 2 }

   s_Check( 'HSetPartition() returns NIL  ', HSetPartition( hData, 16, 2 ), NIL )
   s_Check( 'HGetPartition() after it     ', HGetPartition( hData ), .F. )
   s_Check( 'Pairs stay                   ', Len( hData ), 2 )
   s_Check( 'Order stays                  ', HGetKeys( hData )[ 1 ], "a" )
   s_Check( 'Case match stays             ', HGetCaseMatch( hData ), .T. )
   s_Check( 'AutoAdd stays                ', HGetAutoAdd( hData ), .T. )

   s_Check( 'HSetPartition( hData )       ', s_ErrorCode( {|| HSetPartition( hData ) } ), 0 )
   s_Check( 'HSetPartition( hData, "x" )  ', s_ErrorCode( {|| HSetPartition( hData, "x" ) } ), 0 )
   s_Check( 'HSetPartition( {}, 16 )      ', s_ErrorCode( {|| HSetPartition( {}, 16 ) } ), 1102 )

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
