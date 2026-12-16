/*
 * $DOC$
 * $NAME$
 * HAASetValueAt()
 *
 * $ONELINER$
 * Set the value at a position of an associative array
 *
 * $SYNTAX$
 * HAASetValueAt( hHash, nPos, xValue ) --> NIL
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
 * HAASetValueAt() replaces the value of the pair at position `nPos` in
 * `hHash` with `xValue`. The key and the position of the pair stay the
 * same, and the number of pairs does not change.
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
 * used by HSetValueAt(), and HAASetValueAt() works the same as
 * HSetValueAt() for every hash, with or without HSetAACompatibility().
 *
 * HAASetValueAt() cannot add a pair. Use HSet() to add a new key.
 *
 * $NOTES$
 * `nPos` lower than 1 or greater than `Len( hHash )` raises a bound error
 * with code 1187. The hash is not changed then.
 *
 * A position with a fraction is cut to a whole number, so 2.9 changes
 * position 2.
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
 * HAAGetValueAt(), HAAGetKeyAt(), HAADelAt(), HSetAACompatibility(), HSetValueAt(), HSet()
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
   hSame := hData

   HAASetValueAt( hData, 2, "two" )
   s_Check( 'HAASetValueAt( hData, 2, "two" ) ', hData[ "b" ], "two" )
   s_Check( 'Key at position 2 stays          ', HAAGetKeyAt( hData, 2 ), "b" )
   s_Check( 'Len( hData ) does not change     ', Len( hData ), 3 )
   s_Check( 'Other variable sees the change   ', hSame[ "b" ], "two" )

   HAASetValueAt( hData, 3.9, { 1, 2 } )
   s_Check( 'Position 3.9 changes 3           ', ValType( hData[ "c" ] ), "A" )

   HAASetValueAt( hData, 1, NIL )
   s_Check( 'NIL can be stored                ', hData[ "a" ], NIL )

   HAASetValueAt( hPlain, 1, 100 )
   s_Check( 'Hash without AA mode             ', hPlain[ "x" ], 100 )

   s_Check( 'HAASetValueAt() returns NIL      ', HAASetValueAt( hData, 1, 5 ), NIL )
   s_Check( 'Position 0: error                ', s_ErrorCode( {|| HAASetValueAt( hData, 0, 1 ) } ), 1187 )
   s_Check( 'Position 4: error                ', s_ErrorCode( {|| HAASetValueAt( hData, 4, 1 ) } ), 1187 )
   s_Check( 'Len( hData ) after the error     ', Len( hData ), 3 )
   s_Check( 'HAASetValueAt( 1, 1, 1 ): error  ', s_ErrorCode( {|| HAASetValueAt( 1, 1, 1 ) } ), 1102 )
   s_Check( 'Position "1": error              ', s_ErrorCode( {|| HAASetValueAt( hData, "1", 1 ) } ), 1102 )
   s_Check( 'No xValue: error                 ', s_ErrorCode( {|| HAASetValueAt( hData, 1 ) } ), 1102 )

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
