/*
 * $DOC$
 * $NAME$
 * HScan()
 *
 * $ONELINER$
 * Find a value in a hash
 *
 * $SYNTAX$
 * HScan( hHash, xValue, [nStart], [nCount], [lExact], [lASCII] ) --> nPos
 *
 * $ARGUMENTS$
 * `hHash`: the hash to search.
 *
 * `xValue`: the value to find, or a code block that tests each pair.
 *
 * `nStart`: the position of the first pair to test. The default is 1.
 *
 * `nCount`: the number of pairs to test. The default is all pairs up to
 * the end of the hash.
 *
 * `lExact`: .T. compares strings with the == operator. The default .F.
 * compares them with the = operator.
 *
 * `lASCII`: accepted and ignored.
 *
 * $RETURNS$
 * The position of the first matching pair in `hHash`, or 0 when no pair
 * matches.
 *
 * $DESCRIPTION$
 * HScan() searches the values of `hHash`, not the keys. The values are
 * compared as in AScan():
 *
 * Numbers are compared by value, so 1 and 1.0 match. Strings, logical
 * values and NIL match a value of the same type. Dates match the same
 * date. An array matches only with `lExact` set to .T. and only when it is
 * the same array. A hash value never matches.
 *
 * When `xValue` is a code block, it is called for each pair with the key,
 * the value and the position. The search stops at the first pair for which
 * the block returns .T.
 *
 * A position of 0 counts as 1. A count of 0 tests nothing. A count past
 * the end stops at the last pair. The result is always a position in the
 * whole hash, not in the tested part.
 *
 * An omitted `xValue` searches for NIL.
 *
 * $NOTES$
 * Use HGetKeyAt() or HGetValueAt() with the result to read the pair.
 *
 * `hHash` that is not a hash, or `nStart` or `nCount` that is not a
 * number, raises an argument error.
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
 * HEval(), HGetValues(), HGetKeys(), HHasKey(), AScan()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 10, "b" => "Ann", "c" => 10, "d" => .T., "e" => NIL }

   s_Check( 'HScan( hData, 10 )           ', HScan( hData, 10 ), 1 )
   s_Check( 'HScan( hData, 10.0 )         ', HScan( hData, 10.0 ), 1 )
   s_Check( 'HScan( hData, "Ann" )        ', HScan( hData, "Ann" ), 2 )
   s_Check( 'HScan( hData, .T. )          ', HScan( hData, .T. ), 4 )
   s_Check( 'HScan( hData, NIL )          ', HScan( hData, NIL ), 5 )
   s_Check( 'HScan( hData, 99 )           ', HScan( hData, 99 ), 0 )
   s_Check( 'HScan( hData, "a" ): no keys ', HScan( hData, "a" ), 0 )
   s_Check( 'HScan( hData, 10, 2 )        ', HScan( hData, 10, 2 ), 3 )
   s_Check( 'HScan( hData, 10, 2, 1 )     ', HScan( hData, 10, 2, 1 ), 0 )
   s_Check( 'HScan( hData, "Ann",,, .T. ) ', HScan( hData, "Ann", , , .T. ), 2 )
   s_Check( 'Block with the key           ', HScan( hData, {| xKey | xKey == "c" } ), 3 )
   s_Check( 'Block with the position      ', HScan( hData, {| xKey, xValue, nPos | nPos > 3 } ), 4 )
   s_Check( 'HScan( { => }, 1 )           ', HScan( { => }, 1 ), 0 )
   s_Check( 'HScan( {}, 1 ): error        ', s_ErrorCode( {|| HScan( {}, 1 ) } ), 1102 )
   s_Check( 'HScan() nStart "1": error    ', s_ErrorCode( {|| HScan( hData, 1, "1" ) } ), 1102 )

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
