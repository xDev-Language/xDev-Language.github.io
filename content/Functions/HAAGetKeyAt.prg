/*
 * $DOC$
 * $NAME$
 * HAAGetKeyAt()
 *
 * $ONELINER$
 * Get the key at a position of an associative array
 *
 * $SYNTAX$
 * HAAGetKeyAt( hHash, nPos ) --> xKey
 *
 * $ARGUMENTS$
 * `hHash`: the hash to read.
 *
 * `nPos`: the position of the pair, from 1 to `Len( hHash )`.
 *
 * $RETURNS$
 * The key at position `nPos`.
 *
 * $DESCRIPTION$
 * HAAGetKeyAt() returns the key of the pair at position `nPos` in `hHash`.
 * The hash is not changed.
 *
 * Positions start at 1 and follow the order of adding. The first key added
 * is at position 1, the last one at `Len( hHash )`.
 *
 * A hash in xDev always keeps the order of adding, so associative array
 * compatibility does not change how positions work. HSetAACompatibility()
 * stores nothing in the hash. An AA position is the same as the position
 * used by HGetKeyAt(), and HAAGetKeyAt() gives the same result as
 * HGetKeyAt() for every hash, with or without HSetAACompatibility().
 *
 * $NOTES$
 * `nPos` lower than 1 or greater than `Len( hHash )` raises a bound error
 * with code 1187. This is also the case for an empty hash.
 *
 * A position with a fraction is cut to a whole number, so 2.9 reads
 * position 2.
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
 * HAAGetValueAt(), HAASetValueAt(), HAADelAt(), HAAGetPos(), HSetAACompatibility(), HGetKeyAt(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { => }
   LOCAL hPlain := { "x" => 10, "y" => 20 }
   LOCAL hEmpty := { => }

   HSetAACompatibility( hData, .T. )
   hData[ "a" ] := 1
   hData[ "b" ] := 2
   hData[ "c" ] := 3

   s_Check( 'HAAGetKeyAt( hData, 1 )          ', HAAGetKeyAt( hData, 1 ), "a" )
   s_Check( 'HAAGetKeyAt( hData, 3 )          ', HAAGetKeyAt( hData, 3 ), "c" )
   s_Check( 'Same as HGetKeyAt()              ', HAAGetKeyAt( hData, 2 ), HGetKeyAt( hData, 2 ) )
   s_Check( 'Hash without AA mode             ', HAAGetKeyAt( hPlain, 2 ), "y" )
   s_Check( 'Position 2.9 reads 2             ', HAAGetKeyAt( hData, 2.9 ), "b" )
   s_Check( 'Hash is not changed              ', Len( hData ), 3 )
   s_Check( 'Position 0: error                ', s_ErrorCode( {|| HAAGetKeyAt( hData, 0 ) } ), 1187 )
   s_Check( 'Position 4: error                ', s_ErrorCode( {|| HAAGetKeyAt( hData, 4 ) } ), 1187 )
   s_Check( 'Position -1: error               ', s_ErrorCode( {|| HAAGetKeyAt( hData, -1 ) } ), 1187 )
   s_Check( 'Empty hash: error                ', s_ErrorCode( {|| HAAGetKeyAt( hEmpty, 1 ) } ), 1187 )
   s_Check( 'HAAGetKeyAt( 1, 1 ): error       ', s_ErrorCode( {|| HAAGetKeyAt( 1, 1 ) } ), 1102 )
   s_Check( 'HAAGetKeyAt( hData, "1" ): error ', s_ErrorCode( {|| HAAGetKeyAt( hData, "1" ) } ), 1102 )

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
