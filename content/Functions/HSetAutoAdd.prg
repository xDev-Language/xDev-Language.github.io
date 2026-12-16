/*
 * $DOC$
 * $NAME$
 * HSetAutoAdd()
 *
 * $ONELINER$
 * Turn on or off adding new keys to a hash by assignment
 *
 * $SYNTAX$
 * HSetAutoAdd( hHash, lAutoAdd ) --> hHash
 *
 * $ARGUMENTS$
 * `hHash`: the hash to change.
 *
 * `lAutoAdd`: .T. to let assignment add new keys, .F. to forbid it.
 *
 * $RETURNS$
 * `hHash` itself, not a copy, so calls can be nested.
 *
 * $DESCRIPTION$
 * HSetAutoAdd() sets the AutoAdd attribute of `hHash`. The hash is changed
 * in place. Every variable that holds the same hash sees the change.
 *
 * AutoAdd is on for every new hash: a `{ => }` literal, a literal with
 * pairs and a hash made by Hash().
 *
 * With AutoAdd on, `hHash[ xKey ] := xValue` with a key that is not in the
 * hash adds the pair at the end, so the hash keeps the order of adding.
 *
 * With AutoAdd off, the same assignment raises an error with code 1133 and
 * the hash is not changed. Assignment to a key that is already in the hash
 * works in both modes.
 *
 * HClone() keeps the attribute of the source. HCopy() and HMerge() do not
 * change the attribute of the target.
 *
 * $NOTES$
 * AutoAdd only matters for assignment with the index operator. HSet(),
 * HCopy() and HMerge() add new keys also when AutoAdd is off.
 *
 * Reading a missing key with `hHash[ xKey ]` or HGet() raises an error with
 * code 1132 in both modes. AutoAdd does not give a default value for a
 * missing key.
 *
 * `hHash` that is not a hash, or `lAutoAdd` that is not a logical value,
 * raises an argument error.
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
 * HGetAutoAdd(), HSetCaseMatch(), HSet(), HGet(), HHasKey(), HClone(), HCopy()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1 }
   LOCAL hResult

   hData[ "b" ] := 2
   s_Check( 'AutoAdd on: "b" added        ', Len( hData ), 2 )
   s_Check( 'New key goes to the end      ', HGetKeys( hData )[ 2 ], "b" )

   hResult := HSetAutoAdd( hData, .F. )
   s_Check( 'Returns a hash               ', ValType( hResult ), "H" )
   s_Check( 'Returns the same hash        ', HGetAutoAdd( hData ), .F. )

   s_Check( 'hData[ "c" ] := 3: error     ', s_ErrorCode( {|| hData[ "c" ] := 3 } ), 1133 )
   s_Check( 'Hash is not changed          ', Len( hData ), 2 )

   hData[ "a" ] := 10
   s_Check( 'Existing key can be set      ', hData[ "a" ], 10 )

   HSet( hData, "d", 4 )
   s_Check( 'HSet() still adds            ', HHasKey( hData, "d" ), .T. )

   s_Check( 'hData[ "x" ]: error          ', s_ErrorCode( {|| hData[ "x" ] } ), 1132 )

   HSetAutoAdd( hData, .T. )
   hData[ "c" ] := 3
   s_Check( 'AutoAdd on again: "c" added  ', hData[ "c" ], 3 )
   s_Check( 'hData[ "y" ]: error          ', s_ErrorCode( {|| hData[ "y" ] } ), 1132 )

   s_Check( 'Nested calls                 ', HGetCaseMatch( HSetAutoAdd( HSetCaseMatch( { => }, .F. ), .F. ) ), .F. )

   s_Check( 'HSetAutoAdd( {}, .F. )       ', s_ErrorCode( {|| HSetAutoAdd( {}, .F. ) } ), 1102 )
   s_Check( 'HSetAutoAdd( hData, 1 )      ', s_ErrorCode( {|| HSetAutoAdd( hData, 1 ) } ), 1102 )
   s_Check( 'HSetAutoAdd( hData )         ', s_ErrorCode( {|| HSetAutoAdd( hData ) } ), 1102 )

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
