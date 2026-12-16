/*
 * $DOC$
 * $NAME$
 * HDel()
 *
 * $ONELINER$
 * Remove a key and its value from a hash
 *
 * $SYNTAX$
 * HDel( hHash, xKey ) --> NIL
 *
 * $ARGUMENTS$
 * `hHash`: the hash to change.
 *
 * `xKey`: the key to remove. It can be a string, a number, a date or a
 * logical value.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * HDel() removes the pair of `xKey` from `hHash`. The pairs after it move
 * one position up, so the order of the other keys stays the same.
 *
 * The hash is changed in place. Every variable that holds the same hash
 * sees the change.
 *
 * A key that is not in the hash is ignored. No error is raised.
 *
 * A new hash is case sensitive, so "a" and "A" are two keys. After
 * `HSetCaseMatch( hHash, .F. )` string keys are compared without case.
 *
 * $NOTES$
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
 * HSet(), HGet(), HHasKey(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => 2, "c" => 3 }

   HDel( hData, "b" )
   s_Check( 'HDel( hData, "b" )           ', Len( hData ), 2 )
   s_Check( 'HHasKey( hData, "b" )        ', HHasKey( hData, "b" ), .F. )
   s_Check( 'First key after HDel()       ', HGetKeys( hData )[ 1 ], "a" )
   s_Check( 'Second key after HDel()      ', HGetKeys( hData )[ 2 ], "c" )

   HDel( hData, "x" )
   s_Check( 'HDel( hData, "x" ): ignored  ', Len( hData ), 2 )

   HDel( hData, "A" )
   s_Check( 'HDel( hData, "A" ): ignored  ', Len( hData ), 2 )

   s_Check( 'HDel() returns NIL           ', HDel( hData, "a" ), NIL )
   s_Check( 'HDel( 1, "a" ): error        ', s_ErrorCode( {|| HDel( 1, "a" ) } ), 1102 )
   s_Check( 'HDel( hData, {} ): error     ', s_ErrorCode( {|| HDel( hData, {} ) } ), 1102 )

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
