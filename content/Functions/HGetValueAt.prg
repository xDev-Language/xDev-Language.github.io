/*
 * $DOC$
 * $NAME$
 * HGetValueAt()
 *
 * $ONELINER$
 * Get the value at a position in a hash
 *
 * $SYNTAX$
 * HGetValueAt( hHash, nPos ) --> xValue
 *
 * $ARGUMENTS$
 * `hHash`: the hash to read.
 *
 * `nPos`: the position of the pair, from 1 to `Len( hHash )`.
 *
 * $RETURNS$
 * The value stored at position `nPos`.
 *
 * $DESCRIPTION$
 * HGetValueAt() returns the value of the pair at position `nPos` in
 * `hHash`. The hash is not changed.
 *
 * Positions follow the order of adding. They are not sorted. A key whose
 * value was replaced keeps its position. After HDel() the pairs behind the
 * removed one move one position down.
 *
 * The default value of the hash is not used. Only the stored pairs count.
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
 * HGetKeyAt(), HSetValueAt(), HGetPairAt(), HGetPos(), HAAGetValueAt(), HGetValues()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "b" => 1, "a" => "two", 3 => .T. }

   s_Check( 'HGetValueAt( hData, 1 )      ', HGetValueAt( hData, 1 ), 1 )
   s_Check( 'HGetValueAt( hData, 2 )      ', HGetValueAt( hData, 2 ), "two" )
   s_Check( 'HGetValueAt( hData, 3 )      ', HGetValueAt( hData, 3 ), .T. )
   s_Check( 'HGetValueAt( hData, 2.7 )    ', HGetValueAt( hData, 2.7 ), "two" )

   HSet( hData, "b", 10 )
   s_Check( 'Replaced value, same position', HGetValueAt( hData, 1 ), 10 )

   HDel( hData, "b" )
   s_Check( 'Position 1 after HDel()      ', HGetValueAt( hData, 1 ), "two" )

   s_Check( 'HGetValueAt( hData, 0 ): err ', s_ErrorCode( {|| HGetValueAt( hData, 0 ) } ), 1187 )
   s_Check( 'HGetValueAt( hData, 3 ): err ', s_ErrorCode( {|| HGetValueAt( hData, 3 ) } ), 1187 )
   s_Check( 'HGetValueAt( { => }, 1 ): err', s_ErrorCode( {|| HGetValueAt( { => }, 1 ) } ), 1187 )
   s_Check( 'HGetValueAt( {}, 1 ): error  ', s_ErrorCode( {|| HGetValueAt( {}, 1 ) } ), 1102 )
   s_Check( 'HGetValueAt( hData ): error  ', s_ErrorCode( {|| HGetValueAt( hData ) } ), 1102 )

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
