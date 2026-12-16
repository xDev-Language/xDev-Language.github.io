/*
 * $DOC$
 * $NAME$
 * HGetKeys()
 *
 * $ONELINER$
 * Get all keys of a hash in an array
 *
 * $SYNTAX$
 * HGetKeys( hHash ) --> aKeys
 *
 * $ARGUMENTS$
 * `hHash`: the hash to read.
 *
 * $RETURNS$
 * A new array with the keys of `hHash`.
 *
 * $DESCRIPTION$
 * The keys come in the order of adding. A key whose value was replaced
 * keeps its place. A removed key leaves no gap.
 *
 * An empty hash gives an empty array.
 *
 * The array is a copy. Changing it does not change the hash.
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
 * HHasKey(), HGet(), HSet(), HDel()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "b" => 1, "a" => 2, 3 => 3 }
   LOCAL aKeys := HGetKeys( hData )

   s_Check( 'Len( HGetKeys( hData ) )     ', Len( aKeys ), 3 )
   s_Check( 'HGetKeys( hData )[ 1 ]       ', aKeys[ 1 ], "b" )
   s_Check( 'HGetKeys( hData )[ 2 ]       ', aKeys[ 2 ], "a" )
   s_Check( 'HGetKeys( hData )[ 3 ]       ', aKeys[ 3 ], 3 )

   HSet( hData, "c", 4 )
   HDel( hData, "a" )
   aKeys := HGetKeys( hData )
   s_Check( 'Len() after HSet() and HDel()', Len( aKeys ), 3 )
   s_Check( 'Key 2 after HDel()           ', aKeys[ 2 ], 3 )
   s_Check( 'Key 3 after HSet()           ', aKeys[ 3 ], "c" )

   aKeys[ 1 ] := "z"
   s_Check( 'Hash unchanged by the array  ', HHasKey( hData, "b" ), .T. )

   s_Check( 'Len( HGetKeys( { => } ) )    ', Len( HGetKeys( { => } ) ), 0 )
   s_Check( 'HGetKeys( {} ): error        ', s_ErrorCode( {|| HGetKeys( {} ) } ), 1102 )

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
