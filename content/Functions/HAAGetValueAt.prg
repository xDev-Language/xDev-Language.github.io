/*
 * $DOC$
 * $NAME$
 * HAAGetValueAt()
 *
 * $ONELINER$
 * Get the value at a position of an associative array
 *
 * $SYNTAX$
 * HAAGetValueAt( hHash, nPos ) --> xValue
 *
 * $ARGUMENTS$
 * `hHash`: the hash to read.
 *
 * `nPos`: the position of the pair, from 1 to `Len( hHash )`.
 *
 * $RETURNS$
 * The value at position `nPos`.
 *
 * $DESCRIPTION$
 * HAAGetValueAt() returns the value of the pair at position `nPos` in
 * `hHash`. The hash is not changed.
 *
 * Positions start at 1 and follow the order of adding. The first pair added
 * is at position 1, the last one at `Len( hHash )`.
 *
 * A hash in xDev always keeps the order of adding, so associative array
 * compatibility does not change how positions work. HSetAACompatibility()
 * stores nothing in the hash. An AA position is the same as the position
 * used by HGetValueAt(), and HAAGetValueAt() gives the same result as
 * HGetValueAt() for every hash, with or without HSetAACompatibility().
 *
 * The default value of the hash is not used. A wrong position is always an
 * error.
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
 * HAAGetKeyAt(), HAASetValueAt(), HAADelAt(), HSetAACompatibility(), HGetValueAt(), HGetValues()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { => }
   LOCAL hPlain := { "x" => 10, "y" => 20 }
   LOCAL hEmpty := { => }

   HSetAACompatibility( hData, .T. )
   hData[ "a" ] := 1
   hData[ "b" ] := "two"
   hData[ "c" ] := .T.

   s_Check( 'HAAGetValueAt( hData, 1 )          ', HAAGetValueAt( hData, 1 ), 1 )
   s_Check( 'HAAGetValueAt( hData, 2 )          ', HAAGetValueAt( hData, 2 ), "two" )
   s_Check( 'HAAGetValueAt( hData, 3 )          ', HAAGetValueAt( hData, 3 ), .T. )
   s_Check( 'Same as HGetValueAt()              ', HAAGetValueAt( hData, 2 ), HGetValueAt( hData, 2 ) )
   s_Check( 'Hash without AA mode               ', HAAGetValueAt( hPlain, 2 ), 20 )
   s_Check( 'Position 2.9 reads 2               ', HAAGetValueAt( hData, 2.9 ), "two" )
   s_Check( 'Hash is not changed                ', Len( hData ), 3 )
   s_Check( 'Position 0: error                  ', s_ErrorCode( {|| HAAGetValueAt( hData, 0 ) } ), 1187 )
   s_Check( 'Position 4: error                  ', s_ErrorCode( {|| HAAGetValueAt( hData, 4 ) } ), 1187 )
   s_Check( 'Position -1: error                 ', s_ErrorCode( {|| HAAGetValueAt( hData, -1 ) } ), 1187 )
   s_Check( 'Empty hash: error                  ', s_ErrorCode( {|| HAAGetValueAt( hEmpty, 1 ) } ), 1187 )
   s_Check( 'HAAGetValueAt( 1, 1 ): error       ', s_ErrorCode( {|| HAAGetValueAt( 1, 1 ) } ), 1102 )
   s_Check( 'HAAGetValueAt( hData, "1" ): error ', s_ErrorCode( {|| HAAGetValueAt( hData, "1" ) } ), 1102 )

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
