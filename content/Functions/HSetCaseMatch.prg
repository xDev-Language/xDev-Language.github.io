/*
 * $DOC$
 * $NAME$
 * HSetCaseMatch()
 *
 * $ONELINER$
 * Turn case matching of string keys in a hash on or off
 *
 * $SYNTAX$
 * HSetCaseMatch( hHash, lCaseMatch ) --> hHash
 *
 * $ARGUMENTS$
 * `hHash`: the hash to change.
 *
 * `lCaseMatch`: .T. to compare string keys with case, .F. to compare them
 * without case.
 *
 * $RETURNS$
 * `hHash` itself, not a copy, so calls can be nested.
 *
 * $DESCRIPTION$
 * HSetCaseMatch() sets the case match attribute of `hHash`. The hash is
 * changed in place. Every variable that holds the same hash sees the
 * change.
 *
 * Case match is on for every new hash: a `{ => }` literal, a literal with
 * pairs and a hash made by Hash(). With case match on, string keys are
 * compared byte by byte, so "a" and "A" are two keys.
 *
 * With case match off, string keys are compared without case, letter by
 * letter. UTF-8 letters are folded too, the same way as by Lower(), so
 * "Łódź" and "ŁÓDŹ" are the same key. Each letter is folded to one letter,
 * so a letter is never matched with two letters. A byte that is not valid
 * UTF-8 only matches the same byte.
 *
 * A key keeps the text it was added with. When a key is found without
 * case, HSet() changes its value and the stored key text stays as it was.
 *
 * Every call rebuilds the lookup table of the hash, so the keys already in
 * the hash are found by the new rule at once. The order of the pairs does
 * not change.
 *
 * HClone() keeps the attribute of the source. HCopy() and HMerge() do not
 * change the attribute of the target. Pairs are added to the target by the
 * rule of the target.
 *
 * $NOTES$
 * Turning case match off does not merge keys that differ only in case.
 * When "a" and "A" are both in the hash, both pairs stay. A lookup by key
 * then finds the pair that was added first. The other pair can be reached
 * only by its position. Turn case match off on an empty hash to avoid this.
 *
 * The attribute only matters for string keys. Numbers, dates and logical
 * values are compared the same way in both modes.
 *
 * `hHash` that is not a hash, or `lCaseMatch` that is not a logical value,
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
 * HGetCaseMatch(), HSetAutoAdd(), HSet(), HGet(), HHasKey(), HGetKeys(), HClone(), HCopy()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "Name" => "Ann" }
   LOCAL hTwo := { "a" => 1, "A" => 2 }
   LOCAL hCity := HSetCaseMatch( { => }, .F. )
   LOCAL hSource := { "a" => 1, "A" => 2 }
   LOCAL hTarget := HSetCaseMatch( { => }, .F. )
   LOCAL hResult

   s_Check( 'HHasKey( hData, "NAME" )     ', HHasKey( hData, "NAME" ), .F. )

   hResult := HSetCaseMatch( hData, .F. )
   s_Check( 'Returns a hash               ', ValType( hResult ), "H" )
   HSet( hResult, "age", 30 )
   s_Check( 'Returns the same hash        ', HHasKey( hData, "age" ), .T. )

   s_Check( 'HHasKey( hData, "NAME" )     ', HHasKey( hData, "NAME" ), .T. )
   s_Check( 'hData[ "name" ]              ', hData[ "name" ], "Ann" )

   HSet( hData, "NAME", "Bob" )
   s_Check( 'Value changed                ', hData[ "Name" ], "Bob" )
   s_Check( 'Key text stays "Name"        ', HGetKeys( hData )[ 1 ], "Name" )
   s_Check( 'No new key                   ', Len( hData ), 2 )

   HSet( hCity, "Łódź", 1 )
   s_Check( 'UTF-8: "ŁÓDŹ" found          ', HHasKey( hCity, "ŁÓDŹ" ), .T. )
   s_Check( 'UTF-8: "łódź" value          ', HGet( hCity, "łódź" ), 1 )

   HSetCaseMatch( hData, .T. )
   s_Check( 'Back on: "NAME" missing      ', HHasKey( hData, "NAME" ), .F. )
   s_Check( 'Back on: "Name" found        ', HHasKey( hData, "Name" ), .T. )

   HSetCaseMatch( hTwo, .F. )
   s_Check( 'Both pairs stay              ', Len( hTwo ), 2 )
   s_Check( 'First added pair is found    ', hTwo[ "A" ], 1 )

   HCopy( hSource, hTarget )
   s_Check( 'HCopy() into .F. target      ', Len( hTarget ), 1 )
   s_Check( 'Target keeps .F.             ', HGetCaseMatch( hTarget ), .F. )

   s_Check( 'HSetCaseMatch( {}, .F. )     ', s_ErrorCode( {|| HSetCaseMatch( {}, .F. ) } ), 1102 )
   s_Check( 'HSetCaseMatch( hData, 1 )    ', s_ErrorCode( {|| HSetCaseMatch( hData, 1 ) } ), 1102 )
   s_Check( 'HSetCaseMatch( hData )       ', s_ErrorCode( {|| HSetCaseMatch( hData ) } ), 1102 )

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
