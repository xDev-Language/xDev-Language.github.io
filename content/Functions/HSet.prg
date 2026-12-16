/*
 * $DOC$
 * $NAME$
 * HSet()
 *
 * $ONELINER$
 * Set the value of a key in a hash
 *
 * $SYNTAX$
 * HSet( hHash, xKey, xValue ) --> NIL
 *
 * $ARGUMENTS$
 * `hHash`: the hash to change.
 *
 * `xKey`: the key. It can be a string, a number, a date or a logical value.
 *
 * `xValue`: the value to store. It can be of any type.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * HSet() stores `xValue` under `xKey` in `hHash`. When the key is already
 * in the hash, its value is replaced and the key keeps its position. When
 * the key is new, the pair is added at the end, so the hash keeps the order
 * of adding.
 *
 * The hash is changed in place. Every variable that holds the same hash
 * sees the change.
 *
 * A number key is compared by value, so 1 and 1.0 are the same key.
 *
 * A new hash is case sensitive, so "a" and "A" are two keys. After
 * `HSetCaseMatch( hHash, .F. )` string keys are compared without case, also
 * for UTF-8 letters.
 *
 * $NOTES$
 * An omitted `xValue` stores NIL.
 *
 * `hHash` that is not a hash, or `xKey` of another type, raises an argument
 * error.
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
 * HGet(), HDel(), HHasKey(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => 2 }
   LOCAL hCase := { "a" => 1 }
   LOCAL hNum := { => }

   HSet( hData, "c", 3 )
   s_Check( 'HSet( hData, "c", 3 )        ', hData[ "c" ], 3 )
   s_Check( 'Len( hData ) after adding    ', Len( hData ), 3 )
   s_Check( 'New key goes to the end      ', HGetKeys( hData )[ 3 ], "c" )

   HSet( hData, "a", 10 )
   s_Check( 'HSet( hData, "a", 10 )       ', hData[ "a" ], 10 )
   s_Check( 'Len( hData ) after replacing ', Len( hData ), 3 )
   s_Check( 'Replaced key keeps position  ', HGetKeys( hData )[ 1 ], "a" )

   s_Check( 'HSet() returns NIL           ', HSet( hData, "d", 4 ), NIL )

   HSet( hCase, "A", 2 )
   s_Check( 'Case sensitive: "A" is new   ', Len( hCase ), 2 )

   HSet( hNum, 1, "one" )
   HSet( hNum, 1.0, "uno" )
   s_Check( '1 and 1.0 are the same key   ', Len( hNum ), 1 )
   s_Check( 'Value under 1                ', hNum[ 1 ], "uno" )

   s_Check( 'HSet( 1, "a", 1 ): error     ', s_ErrorCode( {|| HSet( 1, "a", 1 ) } ), 1102 )
   s_Check( 'HSet( hData, {}, 1 ): error  ', s_ErrorCode( {|| HSet( hData, {}, 1 ) } ), 1102 )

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
