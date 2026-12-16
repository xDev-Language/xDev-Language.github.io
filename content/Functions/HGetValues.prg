/*
 * $DOC$
 * $NAME$
 * HGetValues()
 *
 * $ONELINER$
 * Get all values of a hash in an array
 *
 * $SYNTAX$
 * HGetValues( hHash ) --> aValues
 *
 * $ARGUMENTS$
 * `hHash`: the hash to read.
 *
 * $RETURNS$
 * A new array with the values of `hHash`.
 *
 * $DESCRIPTION$
 * The values come in the order of the keys, which is the order of adding.
 * Element n of the result belongs to element n of HGetKeys().
 *
 * An empty hash gives an empty array.
 *
 * The array is new. Putting another value into it does not change the
 * hash. A value that is an array or a hash is not cloned, so it is shared
 * by the hash and the result.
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
 * HGetKeys(), HGet(), HSet(), HDel(), HEval()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "b" => 10, "a" => "text", 3 => .T. }
   LOCAL aValues := HGetValues( hData )

   s_Check( 'Len( HGetValues( hData ) )   ', Len( aValues ), 3 )
   s_Check( 'HGetValues( hData )[ 1 ]     ', aValues[ 1 ], 10 )
   s_Check( 'HGetValues( hData )[ 2 ]     ', aValues[ 2 ], "text" )
   s_Check( 'HGetValues( hData )[ 3 ]     ', aValues[ 3 ], .T. )

   HSet( hData, "b", 20 )
   HDel( hData, "a" )
   aValues := HGetValues( hData )
   s_Check( 'Len() after HDel()           ', Len( aValues ), 2 )
   s_Check( 'Value 1 after HSet()         ', aValues[ 1 ], 20 )
   s_Check( 'Value 2 after HDel()         ', aValues[ 2 ], .T. )

   aValues[ 1 ] := 0
   s_Check( 'Hash unchanged by the array  ', hData[ "b" ], 20 )

   s_Check( 'Len( HGetValues( { => } ) )  ', Len( HGetValues( { => } ) ), 0 )
   s_Check( 'HGetValues( {} ): error      ', s_ErrorCode( {|| HGetValues( {} ) } ), 1102 )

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
