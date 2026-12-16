/*
 * $DOC$
 * $NAME$
 * HGet()
 *
 * $ONELINER$
 * Get the value of a key in a hash
 *
 * $SYNTAX$
 * HGet( hHash, xKey ) --> xValue
 *
 * $ARGUMENTS$
 * `hHash`: the hash to read.
 *
 * `xKey`: the key. It can be a string, a number, a date or a logical value.
 *
 * $RETURNS$
 * The value stored under `xKey`.
 *
 * $DESCRIPTION$
 * HGet() looks for `xKey` in `hHash` and returns its value. The hash is not
 * changed.
 *
 * A number key is compared by value, so 1 and 1.0 are the same key.
 *
 * A new hash is case sensitive, so "a" and "A" are two keys. After
 * `HSetCaseMatch( hHash, .F. )` string keys are compared without case, also
 * for UTF-8 letters.
 *
 * $NOTES$
 * A key that is not in the hash raises an error with code 1132. Use
 * HHasKey() first when the key can be missing.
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
 * HSet(), HDel(), HHasKey(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => "two", 3 => .T. }

   s_Check( 'HGet( hData, "a" )           ', HGet( hData, "a" ), 1 )
   s_Check( 'HGet( hData, "b" )           ', HGet( hData, "b" ), "two" )
   s_Check( 'HGet( hData, 3 )             ', HGet( hData, 3 ), .T. )
   s_Check( 'HGet( hData, 3.0 )           ', HGet( hData, 3.0 ), .T. )
   s_Check( 'HGet( hData, "A" ): error    ', s_ErrorCode( {|| HGet( hData, "A" ) } ), 1132 )
   s_Check( 'HGet( hData, "x" ): error    ', s_ErrorCode( {|| HGet( hData, "x" ) } ), 1132 )
   s_Check( 'HGet( 1, "a" ): error        ', s_ErrorCode( {|| HGet( 1, "a" ) } ), 1102 )
   s_Check( 'HGet( hData, {} ): error     ', s_ErrorCode( {|| HGet( hData, {} ) } ), 1102 )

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
