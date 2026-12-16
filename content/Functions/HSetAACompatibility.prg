/*
 * $DOC$
 * $NAME$
 * HSetAACompatibility()
 *
 * $ONELINER$
 * Turn the associative array mode of a hash on or off
 *
 * $SYNTAX$
 * HSetAACompatibility( hHash, lToggle ) --> lSuccess
 *
 * $ARGUMENTS$
 * `hHash`: the hash.
 *
 * `lToggle`: .T. to turn the associative array mode on, .F. to turn it off.
 *
 * $RETURNS$
 * .T. when the hash is in associative array mode after the call, .F.
 * otherwise. The result is always the value of `lToggle`.
 *
 * $DESCRIPTION$
 * An associative array (AA) is a hash whose pairs have positions in the
 * order of adding. The first key added is at position 1, the second at
 * position 2, and so on. A key whose value is replaced keeps its position.
 * A removed key leaves no gap, the keys after it move one position up.
 *
 * The AA mode is known from xBase hashes that keep their keys in an internal
 * sorted order. In such a hash the AA mode adds a second numbering, the
 * order of adding, called the virtual AA position. The internal sorted
 * position is called the real position. HGetVAAPos(), HAAGetPos() and
 * HAAGetRealPos() convert between the two numberings.
 *
 * An xDev hash has no internal sorted order. Every hash keeps its pairs in
 * the order of adding from the start, so every hash is always in AA mode
 * and the virtual position of a key is the same number as its real
 * position. The functions for positions, such as HGetKeyAt(),
 * HGetValueAt() and HGetPos(), and the HAA functions, such as
 * HAAGetKeyAt(), HAAGetValueAt(), HAASetValueAt() and HAADelAt(), all use
 * this one numbering.
 *
 * Because of this, HSetAACompatibility() changes nothing in `hHash`. It
 * only reports the result.
 *
 * - `lToggle` .T. succeeds and returns .T. The hash already is in AA mode.
 *
 * - `lToggle` .F. returns .F. The AA mode cannot be turned off, so the hash
 *   stays in it and HGetAACompatibility() still returns .T.
 *
 * The hash can be empty or not, the result is the same. Code that turns
 * the AA mode on for a new empty hash before it adds keys works unchanged.
 *
 * $NOTES$
 * `hHash` that is not a hash, or `lToggle` that is not a logical value,
 * raises an argument error with code 1102. An omitted `lToggle` is an
 * argument error too.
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
 * HGetAACompatibility(), HGetVAAPos(), HAAGetPos(), HAAGetRealPos(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { => }

   s_Check( 'Turn AA mode on: .T.         ', HSetAACompatibility( hData, .T. ), .T. )
   s_Check( 'HGetAACompatibility() after  ', HGetAACompatibility( hData ), .T. )

   HSet( hData, "b", 1 )
   HSet( hData, "a", 2 )
   HSet( hData, "c", 3 )
   s_Check( 'Order of adding: key 1       ', HGetKeys( hData )[ 1 ], "b" )
   s_Check( 'Order of adding: key 2       ', HGetKeys( hData )[ 2 ], "a" )
   s_Check( 'Order of adding: key 3       ', HGetKeys( hData )[ 3 ], "c" )

   s_Check( 'On for a filled hash: .T.    ', HSetAACompatibility( hData, .T. ), .T. )
   s_Check( 'Turn AA mode off: .F.        ', HSetAACompatibility( hData, .F. ), .F. )
   s_Check( 'Still in AA mode after .F.   ', HGetAACompatibility( hData ), .T. )
   s_Check( 'Hash unchanged after .F.     ', HGetKeys( hData )[ 1 ], "b" )
   s_Check( 'Len( hData ) unchanged       ', Len( hData ), 3 )

   s_Check( 'HSetAACompatibility( {} ...  ', s_ErrorCode( {|| HSetAACompatibility( {}, .T. ) } ), 1102 )
   s_Check( 'lToggle not logical: error   ', s_ErrorCode( {|| HSetAACompatibility( hData, 1 ) } ), 1102 )
   s_Check( 'lToggle omitted: error       ', s_ErrorCode( {|| HSetAACompatibility( hData ) } ), 1102 )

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
