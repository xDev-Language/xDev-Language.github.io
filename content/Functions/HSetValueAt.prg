/*
 * $DOC$
 * $NAME$
 * HSetValueAt()
 *
 * $ONELINER$
 * Set the value at a position in a hash
 *
 * $SYNTAX$
 * HSetValueAt( hHash, nPos, xValue ) --> NIL
 *
 * $ARGUMENTS$
 * `hHash`: the hash to change.
 *
 * `nPos`: the position of the pair, from 1 to `Len( hHash )`.
 *
 * `xValue`: the new value. It can be of any type.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * HSetValueAt() replaces the value of the pair at position `nPos` in
 * `hHash` with `xValue`. The key and its position do not change, and no
 * pair is added.
 *
 * The hash is changed in place. Every variable that holds the same hash
 * sees the change.
 *
 * Positions follow the order of adding. They are not sorted. After HDel()
 * the pairs behind the removed one move one position down.
 *
 * A number with decimals in `nPos` is cut to its whole part, so 2.7 is
 * position 2.
 *
 * $NOTES$
 * A position below 1 or above `Len( hHash )` raises a bound error with code
 * 1187, and the hash is not changed. An empty hash has no valid position.
 *
 * `hHash` that is not a hash, `nPos` that is not a number, or a missing
 * `xValue` raises argument error 1102. To store NIL, pass NIL.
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
 * HGetValueAt(), HGetKeyAt(), HGetPos(), HAASetValueAt(), HSet()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => 2 }
   LOCAL hSame := hData

   HSetValueAt( hData, 2, "two" )
   s_Check( 'HSetValueAt( hData, 2, "two")', hData[ "b" ], "two" )
   s_Check( 'Key at position 2 unchanged  ', HGetKeyAt( hData, 2 ), "b" )
   s_Check( 'Len( hData ) unchanged       ', Len( hData ), 2 )
   s_Check( 'Seen through another variable', hSame[ "b" ], "two" )

   HSetValueAt( hData, 1.9, 100 )
   s_Check( 'HSetValueAt( hData, 1.9, 100)', hData[ "a" ], 100 )

   HSetValueAt( hData, 1, NIL )
   s_Check( 'HSetValueAt( hData, 1, NIL ) ', hData[ "a" ], NIL )

   s_Check( 'HSetValueAt() returns NIL    ', HSetValueAt( hData, 1, 1 ), NIL )

   s_Check( 'HSetValueAt( hData, 0 ): err ', s_ErrorCode( {|| HSetValueAt( hData, 0, 1 ) } ), 1187 )
   s_Check( 'HSetValueAt( hData, 3 ): err ', s_ErrorCode( {|| HSetValueAt( hData, 3, 1 ) } ), 1187 )
   s_Check( 'Len( hData ) after the error ', Len( hData ), 2 )
   s_Check( 'HSetValueAt( {}, 1 ): error  ', s_ErrorCode( {|| HSetValueAt( {}, 1, 1 ) } ), 1102 )
   s_Check( 'HSetValueAt( hData, "1" ): er', s_ErrorCode( {|| HSetValueAt( hData, "1", 1 ) } ), 1102 )
   s_Check( 'HSetValueAt( hData, 1 ): err ', s_ErrorCode( {|| HSetValueAt( hData, 1 ) } ), 1102 )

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
