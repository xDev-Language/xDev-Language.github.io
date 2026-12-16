/*
 * $DOC$
 * $NAME$
 * HAADelAt()
 *
 * $ONELINER$
 * Remove the pair at a position of an associative array
 *
 * $SYNTAX$
 * HAADelAt( hHash, nPos ) --> NIL
 *
 * $ARGUMENTS$
 * `hHash`: the hash to change.
 *
 * `nPos`: the position of the pair to remove, from 1 to `Len( hHash )`.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * HAADelAt() removes the key and the value at position `nPos` from `hHash`.
 * The pairs after it move one position up, so each later position goes down
 * by 1 and the order of the other keys stays the same. `Len( hHash )` goes
 * down by 1.
 *
 * The hash is changed in place. Every variable that holds the same hash
 * sees the change.
 *
 * Positions start at 1 and follow the order of adding. The first pair added
 * is at position 1, the last one at `Len( hHash )`.
 *
 * A hash in xDev always keeps the order of adding, so associative array
 * compatibility does not change how positions work. HSetAACompatibility()
 * stores nothing in the hash. An AA position is the same as the position
 * used by HDelAt(), and HAADelAt() works the same as HDelAt() for every
 * hash, with or without HSetAACompatibility().
 *
 * $NOTES$
 * `nPos` lower than 1 or greater than `Len( hHash )` raises a bound error
 * with code 1187. The hash is not changed then. This is not like HDel(),
 * which ignores a key that is not in the hash.
 *
 * A position with a fraction is cut to a whole number, so 2.9 removes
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
 * HAAGetKeyAt(), HAAGetValueAt(), HAASetValueAt(), HSetAACompatibility(), HDelAt(), HDel()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { => }
   LOCAL hPlain := { "x" => 10, "y" => 20 }
   LOCAL hSame

   HSetAACompatibility( hData, .T. )
   hData[ "a" ] := 1
   hData[ "b" ] := 2
   hData[ "c" ] := 3
   hData[ "d" ] := 4
   hSame := hData

   HAADelAt( hData, 2 )
   s_Check( 'HAADelAt( hData, 2 )           ', Len( hData ), 3 )
   s_Check( 'HHasKey( hData, "b" )          ', HHasKey( hData, "b" ), .F. )
   s_Check( 'Position 1 after HAADelAt()    ', HAAGetKeyAt( hData, 1 ), "a" )
   s_Check( 'Position 2 after HAADelAt()    ', HAAGetKeyAt( hData, 2 ), "c" )
   s_Check( 'Position 3 after HAADelAt()    ', HAAGetKeyAt( hData, 3 ), "d" )
   s_Check( 'Other variable sees the change ', Len( hSame ), 3 )

   HAADelAt( hData, 3.9 )
   s_Check( 'Position 3.9 removes 3         ', HHasKey( hData, "d" ), .F. )

   HAADelAt( hPlain, 1 )
   s_Check( 'Hash without AA mode           ', HAAGetKeyAt( hPlain, 1 ), "y" )

   s_Check( 'Position 0: error              ', s_ErrorCode( {|| HAADelAt( hData, 0 ) } ), 1187 )
   s_Check( 'Position 3: error              ', s_ErrorCode( {|| HAADelAt( hData, 3 ) } ), 1187 )
   s_Check( 'Len( hData ) after the error   ', Len( hData ), 2 )
   s_Check( 'HAADelAt() returns NIL         ', HAADelAt( hData, 1 ), NIL )
   s_Check( 'HAADelAt( 1, 1 ): error        ', s_ErrorCode( {|| HAADelAt( 1, 1 ) } ), 1102 )
   s_Check( 'HAADelAt( hData, "1" ): error  ', s_ErrorCode( {|| HAADelAt( hData, "1" ) } ), 1102 )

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
