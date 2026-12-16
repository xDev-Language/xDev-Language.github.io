/*
 * $DOC$
 * $NAME$
 * HAAGetRealPos()
 *
 * $ONELINER$
 * Convert an associative array position to the real position
 *
 * $SYNTAX$
 * HAAGetRealPos( hHash, nPos ) --> nRealPos
 *
 * $ARGUMENTS$
 * `hHash`: the hash.
 *
 * `nPos`: the virtual associative array position, counted from 1 in the
 * order of adding.
 *
 * $RETURNS$
 * The real position of the pair at `nPos`, or 0 when `nPos` is outside the
 * range from 1 to `Len( hHash )`.
 *
 * $DESCRIPTION$
 * HAAGetRealPos() converts the virtual associative array position `nPos`
 * to the real position of the same pair. See HSetAACompatibility() for
 * virtual and real positions.
 *
 * An xDev hash keeps its pairs in the order of adding, so the two positions
 * are the same number. For `nPos` from 1 to `Len( hHash )` the result is
 * `nPos` itself. Any other `nPos` gives 0. An empty hash gives 0 for every
 * `nPos`.
 *
 * A number with decimals is cut to its whole part first, so 2.9 is taken as
 * 2 and 0.5 as 0.
 *
 * The hash is not changed.
 *
 * $NOTES$
 * A position out of range is not an error, the result is 0.
 *
 * `hHash` that is not a hash, or `nPos` that is not a number or omitted,
 * raises an argument error with code 1102.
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
 * HSetAACompatibility(), HAAGetPos(), HGetVAAPos(), HGetKeys()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "c" => 1, "a" => 2, "b" => 3 }

   s_Check( 'HAAGetRealPos( hData, 1 )    ', HAAGetRealPos( hData, 1 ), 1 )
   s_Check( 'HAAGetRealPos( hData, 3 )    ', HAAGetRealPos( hData, 3 ), 3 )
   s_Check( 'HAAGetRealPos( hData, 2.9 )  ', HAAGetRealPos( hData, 2.9 ), 2 )
   s_Check( 'HAAGetRealPos( hData, 0 )    ', HAAGetRealPos( hData, 0 ), 0 )
   s_Check( 'HAAGetRealPos( hData, 4 )    ', HAAGetRealPos( hData, 4 ), 0 )
   s_Check( 'HAAGetRealPos( hData, -1 )   ', HAAGetRealPos( hData, -1 ), 0 )
   s_Check( 'HAAGetRealPos( hData, 0.5 )  ', HAAGetRealPos( hData, 0.5 ), 0 )
   s_Check( 'Empty hash gives 0           ', HAAGetRealPos( { => }, 1 ), 0 )

   s_Check( 'Key at the real position     ', HGetKeys( hData )[ HAAGetRealPos( hData, HAAGetPos( hData, "a" ) ) ], "a" )

   HDel( hData, "c" )
   s_Check( 'Position 3 after HDel()      ', HAAGetRealPos( hData, 3 ), 0 )

   s_Check( 'HAAGetRealPos( {}, 1 ): error', s_ErrorCode( {|| HAAGetRealPos( {}, 1 ) } ), 1102 )
   s_Check( 'nPos not a number: error     ', s_ErrorCode( {|| HAAGetRealPos( hData, "1" ) } ), 1102 )
   s_Check( 'nPos omitted: error          ', s_ErrorCode( {|| HAAGetRealPos( hData ) } ), 1102 )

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
