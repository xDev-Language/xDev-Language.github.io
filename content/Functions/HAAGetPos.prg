/*
 * $DOC$
 * $NAME$
 * HAAGetPos()
 *
 * $ONELINER$
 * Get the associative array position of a key
 *
 * $SYNTAX$
 * HAAGetPos( hHash, xKey ) --> nPos
 *
 * $ARGUMENTS$
 * `hHash`: the hash to search.
 *
 * `xKey`: the key. It can be a string, a number, a date or a logical value.
 *
 * $RETURNS$
 * The position of `xKey` from 1, or 0 when the key is not in the hash.
 *
 * $DESCRIPTION$
 * HAAGetPos() returns the virtual associative array position of `xKey`,
 * that is its place in the order of adding. See HSetAACompatibility() for
 * virtual and real positions.
 *
 * An xDev hash keeps its pairs in the order of adding, so this position is
 * also the real position. HAAGetPos() gives the same result as HGetPos(),
 * and the number can be passed to HAAGetKeyAt(), HAAGetValueAt(),
 * HAASetValueAt() and HAADelAt().
 *
 * A key whose value was replaced keeps its position. After a key is
 * removed, the keys after it move one position up.
 *
 * A number key is compared by value, so 1 and 1.0 are the same key. String
 * keys are compared with case unless `HSetCaseMatch( hHash, .F. )` was
 * called.
 *
 * The hash is not changed.
 *
 * $NOTES$
 * A missing key is not an error, the result is 0.
 *
 * `hHash` that is not a hash, or `xKey` of another type or omitted, raises
 * an argument error with code 1102.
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
 * HSetAACompatibility(), HAAGetRealPos(), HGetVAAPos(), HGetPos(), HAAGetKeyAt(), HGetKeys(), HHasKey()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "c" => 1, "a" => 2, 3 => 3 }

   s_Check( 'HAAGetPos( hData, "c" )      ', HAAGetPos( hData, "c" ), 1 )
   s_Check( 'HAAGetPos( hData, "a" )      ', HAAGetPos( hData, "a" ), 2 )
   s_Check( 'HAAGetPos( hData, 3 )        ', HAAGetPos( hData, 3 ), 3 )
   s_Check( 'HAAGetPos( hData, 3.0 )      ', HAAGetPos( hData, 3.0 ), 3 )
   s_Check( 'Missing key gives 0          ', HAAGetPos( hData, "x" ), 0 )
   s_Check( 'Case sensitive: "A" gives 0  ', HAAGetPos( hData, "A" ), 0 )

   HSet( hData, "a", 20 )
   s_Check( 'Replaced key keeps position  ', HAAGetPos( hData, "a" ), 2 )

   HDel( hData, "c" )
   s_Check( 'Position after HDel()        ', HAAGetPos( hData, "a" ), 1 )
   s_Check( 'Removed key gives 0          ', HAAGetPos( hData, "c" ), 0 )

   s_Check( 'Same as HGetKeys() order     ', HGetKeys( hData )[ HAAGetPos( hData, 3 ) ], 3 )

   s_Check( 'HAAGetPos( {}, "a" ): error  ', s_ErrorCode( {|| HAAGetPos( {}, "a" ) } ), 1102 )
   s_Check( 'HAAGetPos( hData, {} ): error', s_ErrorCode( {|| HAAGetPos( hData, {} ) } ), 1102 )
   s_Check( 'HAAGetPos( hData ): error    ', s_ErrorCode( {|| HAAGetPos( hData ) } ), 1102 )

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
