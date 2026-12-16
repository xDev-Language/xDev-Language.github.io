/*
 * $DOC$
 * $NAME$
 * HGetAACompatibility()
 *
 * $ONELINER$
 * Check if a hash is in associative array mode
 *
 * $SYNTAX$
 * HGetAACompatibility( hHash ) --> lIsAssocArray
 *
 * $ARGUMENTS$
 * `hHash`: the hash to check.
 *
 * $RETURNS$
 * .T. for every hash.
 *
 * $DESCRIPTION$
 * HGetAACompatibility() tells whether `hHash` is in associative array (AA)
 * mode, where the pairs have positions in the order of adding. See
 * HSetAACompatibility() for what the AA mode is.
 *
 * An xDev hash always keeps the order of adding, so it is always in AA
 * mode. The result is .T. for a new hash, for an empty hash, for a filled
 * hash and also after `HSetAACompatibility( hHash, .F. )`.
 *
 * The hash is not changed.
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
 * HSetAACompatibility(), HGetVAAPos(), HAAGetPos(), HAAGetRealPos()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hEmpty := { => }
   LOCAL hData := { "b" => 1, "a" => 2 }

   s_Check( 'Empty hash: .T.              ', HGetAACompatibility( hEmpty ), .T. )
   s_Check( 'Filled hash: .T.             ', HGetAACompatibility( hData ), .T. )

   HSetAACompatibility( hData, .F. )
   s_Check( 'After turning it off: .T.    ', HGetAACompatibility( hData ), .T. )

   HSetAACompatibility( hData, .T. )
   s_Check( 'After turning it on: .T.     ', HGetAACompatibility( hData ), .T. )

   s_Check( 'HGetAACompatibility( {} )    ', s_ErrorCode( {|| HGetAACompatibility( {} ) } ), 1102 )
   s_Check( 'HGetAACompatibility() error  ', s_ErrorCode( {|| HGetAACompatibility() } ), 1102 )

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
