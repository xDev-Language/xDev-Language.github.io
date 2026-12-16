/*
 * $DOC$
 * $NAME$
 * HAllocate()
 *
 * $ONELINER$
 * Reserve room for pairs in a hash
 *
 * $SYNTAX$
 * HAllocate( hHash, nCount ) --> NIL
 *
 * $ARGUMENTS$
 * `hHash`: the hash.
 *
 * `nCount`: the number of pairs to reserve room for.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * HAllocate() only checks its arguments and does nothing else. A hash grows
 * by itself when pairs are added, so no room has to be reserved first.
 *
 * The hash is not changed. Its length, its keys, its values and their order
 * stay the same.
 *
 * Any number is accepted as `nCount`, also 0 or a negative number.
 *
 * $NOTES$
 * `hHash` that is not a hash, or `nCount` that is not a number or is
 * missing, raises an argument error.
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
 * Hash(), HSet(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => 2 }

   s_Check( 'HAllocate() returns NIL      ', HAllocate( hData, 1000 ), NIL )
   s_Check( 'Len( hData ) unchanged       ', Len( hData ), 2 )
   s_Check( 'First key unchanged          ', HGetKeys( hData )[ 1 ], "a" )
   s_Check( 'Value unchanged              ', hData[ "b" ], 2 )

   s_Check( 'HAllocate( hData, 0 )        ', s_ErrorCode( {|| HAllocate( hData, 0 ) } ), 0 )
   s_Check( 'HAllocate( hData, -5 )       ', s_ErrorCode( {|| HAllocate( hData, -5 ) } ), 0 )

   HSet( hData, "c", 3 )
   s_Check( 'Adding still works           ', Len( hData ), 3 )

   s_Check( 'HAllocate( {}, 10 ): error   ', s_ErrorCode( {|| HAllocate( {}, 10 ) } ), 1102 )
   s_Check( 'HAllocate( h, "10" ): error  ', s_ErrorCode( {|| HAllocate( hData, "10" ) } ), 1102 )
   s_Check( 'HAllocate( hData ): error    ', s_ErrorCode( {|| HAllocate( hData ) } ), 1102 )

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
