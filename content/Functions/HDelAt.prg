/*
 * $DOC$
 * $NAME$
 * HDelAt()
 *
 * $ONELINER$
 * Remove the pair at a position from a hash
 *
 * $SYNTAX$
 * HDelAt( hHash, nPos ) --> NIL
 *
 * $ARGUMENTS$
 * `hHash`: the hash to change.
 *
 * `nPos`: the position of the pair to remove. The first pair has position 1.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * HDelAt() removes the key and the value at position `nPos` from `hHash`.
 * The positions follow the order of adding. The pairs after `nPos` move one
 * position up, so the order of the other keys stays the same.
 *
 * The hash is changed in place. Every variable that holds the same hash
 * sees the change.
 *
 * A decimal part of `nPos` is cut off, so 1.9 removes the pair at
 * position 1.
 *
 * To remove a pair by its key, use HDel().
 *
 * $NOTES$
 * A position below 1 or above `Len( hHash )` raises a bound error with code
 * 1187. The hash is not changed then.
 *
 * `hHash` that is not a hash, or `nPos` that is not a number or is missing,
 * raises an argument error.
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
 * HDel(), HGetKeyAt(), HGetPos(), HAADelAt(), HGetKeys(), HGetValues(), HScan(), HSet()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => 2, "c" => 3, "d" => 4 }
   LOCAL hSame := hData

   HDelAt( hData, 2 )
   s_Check( 'HDelAt( hData, 2 )           ', Len( hData ), 3 )
   s_Check( 'HHasKey( hData, "b" )        ', HHasKey( hData, "b" ), .F. )
   s_Check( 'First key after HDelAt()     ', HGetKeys( hData )[ 1 ], "a" )
   s_Check( 'Second key after HDelAt()    ', HGetKeys( hData )[ 2 ], "c" )
   s_Check( 'Value of "c" kept            ', hData[ "c" ], 3 )
   s_Check( 'Changed in place             ', Len( hSame ), 3 )

   HDelAt( hData, 1.9 )
   s_Check( 'HDelAt( hData, 1.9 )         ', HGetKeys( hData )[ 1 ], "c" )

   s_Check( 'HDelAt() returns NIL         ', HDelAt( hData, Len( hData ) ), NIL )
   s_Check( 'Last pair removed            ', HGetKeys( hData )[ 1 ], "c" )
   s_Check( 'Len( hData ) at the end      ', Len( hData ), 1 )

   s_Check( 'HDelAt( hData, 0 ): error    ', s_ErrorCode( {|| HDelAt( hData, 0 ) } ), 1187 )
   s_Check( 'HDelAt( hData, 2 ): error    ', s_ErrorCode( {|| HDelAt( hData, 2 ) } ), 1187 )
   s_Check( 'HDelAt( hData, -1 ): error   ', s_ErrorCode( {|| HDelAt( hData, -1 ) } ), 1187 )
   s_Check( 'No change after the error    ', Len( hData ), 1 )
   s_Check( 'HDelAt( { => }, 1 ): error   ', s_ErrorCode( {|| HDelAt( { => }, 1 ) } ), 1187 )
   s_Check( 'HDelAt( {}, 1 ): error       ', s_ErrorCode( {|| HDelAt( {}, 1 ) } ), 1102 )
   s_Check( 'HDelAt( hData, "1" ): error  ', s_ErrorCode( {|| HDelAt( hData, "1" ) } ), 1102 )
   s_Check( 'HDelAt( hData ): error       ', s_ErrorCode( {|| HDelAt( hData ) } ), 1102 )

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
