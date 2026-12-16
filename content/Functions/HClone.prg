/*
 * $DOC$
 * $NAME$
 * HClone()
 *
 * $ONELINER$
 * Make a full copy of a hash
 *
 * $SYNTAX$
 * HClone( hHash ) --> hClone
 *
 * $ARGUMENTS$
 * `hHash`: the hash to copy.
 *
 * $RETURNS$
 * A new hash with the same keys and values as `hHash`.
 *
 * $DESCRIPTION$
 * HClone() makes a deep copy. A value that is a hash becomes a new hash
 * too, copied the same way. A value that is an array is copied as by
 * AClone(). Other values are copied as they are.
 *
 * The pairs keep their order. The copy also keeps the attributes of the
 * source, such as case matching and AutoAdd, and its default value.
 *
 * When the same hash is met again inside `hHash`, the copy made before is
 * used again. A hash that holds itself is copied without an endless loop.
 *
 * Changing the copy does not change `hHash`, and changing `hHash` does not
 * change the copy.
 *
 * $NOTES$
 * `hHash` that is not a hash raises an argument error.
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
 * HCopy(), HMerge(), HGetKeys(), HGetValues(), AClone()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "name" => "Ann", "tags" => { 1, 2 }, "sub" => { "x" => 1 } }
   LOCAL hCopy := HClone( hData )
   LOCAL aKeys := HGetKeys( hCopy )

   s_Check( 'Len( HGetKeys( hCopy ) )     ', Len( aKeys ), 3 )
   s_Check( 'Key 1 of the copy            ', aKeys[ 1 ], "name" )
   s_Check( 'Key 3 of the copy            ', aKeys[ 3 ], "sub" )
   s_Check( 'hCopy[ "name" ]              ', hCopy[ "name" ], "Ann" )

   HSet( hCopy, "name", "Bob" )
   s_Check( 'Source keeps its value       ', hData[ "name" ], "Ann" )

   hCopy[ "tags" ][ 1 ] := 9
   s_Check( 'Nested array is a copy       ', hData[ "tags" ][ 1 ], 1 )

   HSet( hCopy[ "sub" ], "x", 5 )
   s_Check( 'Nested hash is a copy        ', HGet( hData[ "sub" ], "x" ), 1 )

   HSet( hCopy, "new", 1 )
   s_Check( 'New key only in the copy     ', HHasKey( hData, "new" ), .F. )

   s_Check( 'Len( HClone( { => } ) )      ', Len( HGetKeys( HClone( { => } ) ) ), 0 )
   s_Check( 'HClone( {} ): error          ', s_ErrorCode( {|| HClone( {} ) } ), 1102 )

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
