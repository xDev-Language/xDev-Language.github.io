/*
 * $DOC$
 * $NAME$
 * AScan()
 *
 * $ONELINER$
 * Scan an array for a value or until a block returns true ( .T. )
 *
 * $SYNTAX$
 * AScan( aTarget, expSearch, [nStart], [nCount], [lExact] ) --> nStoppedAt
 *
 * $ARGUMENTS$
 * `aTarget`: the array to search.
 *
 * `expSearch`: the value to find, or a code block that gets the value and
 * the position of an element and returns `.T.` for the right one.
 *
 * `nStart`: the first element to check, 1 by default.
 *
 * `nCount`: how many elements to check. By default all from `nStart`.
 *
 * `lExact`: `.T.` compares with `==`. The default `.F.` compares with `=`.
 *
 * $RETURNS$
 * The position of the first element found. 0 when there is none.
 *
 * $DESCRIPTION$
 * AScan() stops at the first element equal to the value. Elements of another
 * type are passed over without an error.
 *
 * With `=` a string is found by its beginning: `"An"` finds `"Anna"`. Give
 * `.T.` as `lExact` when the whole string must be the same.
 *
 * A code block finds anything else, for example a row in a table:
 * `AScan( aPeople, {| aRow | aRow[ 1 ] == "Ewa" } )`.
 *
 * $NOTES$
 * An array is found only with `lExact` and only when it is the same array,
 * not another one with the same values.
 *
 * `aTarget` that is not an array, or a missing `expSearch`, raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * AScan( aNames, "Ewa" )                     OK
 * AScan( aNames, "An" )                      OK
 * AScan( aNames, "An", , , .T. )             OK
 * AScan( aPrices, {| n | n > 10 } )          OK
 * AScan( aNames, "Anna", 2 )                 OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AEval(), ASort()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aNames  := { "Anna", "Andrzej", "Ewa" }
   LOCAL aPrices := { 4.50, 12.40, 3.20 }

   Check( 'AScan( aNames, "Ewa" )                     ', AScan( aNames, "Ewa" ), 3 )
   Check( 'AScan( aNames, "An" )                      ', AScan( aNames, "An" ), 1 )
   Check( 'AScan( aNames, "An", , , .T. )             ', AScan( aNames, "An", , , .T. ), 0 )
   Check( 'AScan( aPrices, {| n | n > 10 } )          ', AScan( aPrices, {| n | n > 10 } ), 2 )
   Check( 'AScan( aNames, "Anna", 2 )                 ', AScan( aNames, "Anna", 2 ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
