/*
 * $DOC$
 * $NAME$
 * HGetVAAPos()
 *
 * $ONELINER$
 * Get the real positions of all keys in the order of adding
 *
 * $SYNTAX$
 * HGetVAAPos( hHash ) --> aRealPos
 *
 * $ARGUMENTS$
 * `hHash`: the hash to read.
 *
 * $RETURNS$
 * A new array with one number for each pair of `hHash`. In xDev it is
 * always `{ 1, 2, 3, ..., Len( hHash ) }`.
 *
 * $DESCRIPTION$
 * HGetVAAPos() returns an array whose element N is the real position of the
 * key at virtual associative array position N. See HSetAACompatibility()
 * for virtual and real positions.
 *
 * An xDev hash keeps its pairs in the order of adding, so the virtual and
 * the real position of every key is the same number. The array therefore
 * holds the numbers from 1 to `Len( hHash )` in order. After keys are
 * added or removed, a new call gives the new count.
 *
 * An empty hash gives an empty array.
 *
 * The array is a copy. Changing it does not change the hash.
 *
 * $NOTES$
 * `hHash` that is not a hash raises an argument error with code 1102.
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
 * HSetAACompatibility(), HAAGetRealPos(), HAAGetPos(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "c" => 1, "a" => 2, "b" => 3 }
   LOCAL aPos := HGetVAAPos( hData )

   s_Check( 'Len( HGetVAAPos( hData ) )   ', Len( aPos ), 3 )
   s_Check( 'HGetVAAPos( hData )[ 1 ]     ', aPos[ 1 ], 1 )
   s_Check( 'HGetVAAPos( hData )[ 2 ]     ', aPos[ 2 ], 2 )
   s_Check( 'HGetVAAPos( hData )[ 3 ]     ', aPos[ 3 ], 3 )
   s_Check( 'Key at real position 1       ', HGetKeys( hData )[ aPos[ 1 ] ], "c" )

   HSet( hData, "d", 4 )
   HDel( hData, "a" )
   aPos := HGetVAAPos( hData )
   s_Check( 'Len() after HSet() and HDel()', Len( aPos ), 3 )
   s_Check( 'Element 3 after the change   ', aPos[ 3 ], 3 )

   aPos[ 1 ] := 99
   s_Check( 'Hash unchanged by the array  ', HGetVAAPos( hData )[ 1 ], 1 )

   s_Check( 'Len( HGetVAAPos( { => } ) )  ', Len( HGetVAAPos( { => } ) ), 0 )
   s_Check( 'HGetVAAPos( {} ): error      ', s_ErrorCode( {|| HGetVAAPos( {} ) } ), 1102 )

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
