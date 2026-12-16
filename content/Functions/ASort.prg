/*
 * $DOC$
 * $NAME$
 * ASort()
 *
 * $ONELINER$
 * Sort an array
 *
 * $SYNTAX$
 * ASort( aTarget, [nStart], [nCount], [bOrder] ) --> aTarget
 *
 * $ARGUMENTS$
 * `aTarget`: the array to sort.
 *
 * `nStart`: the first element to sort, 1 by default.
 *
 * `nCount`: how many elements to sort. By default all from `nStart`.
 *
 * `bOrder`: a code block that gets two elements and returns `.T.` when the
 * first one must come before the second one.
 *
 * $RETURNS$
 * `aTarget`.
 *
 * $DESCRIPTION$
 * ASort() changes the order of the elements in the array itself. To keep the
 * old order, sort a copy made with AClone().
 *
 * Without a block the values go from the smallest to the largest. `.F.`
 * comes before `.T.`. With a block any order is possible:
 *
 * - downwards: `{| x, y | x > y }`
 * - a table by its second column: `{| x, y | x[ 2 ] < y[ 2 ] }`
 *
 * $NOTES$
 * An array with different types is sorted without an error. The types come in
 * this order: arrays, code blocks, strings, logical values, dates, numbers,
 * the rest. Arrays are not compared with each other, so a table needs
 * `bOrder`.
 *
 * Elements that are equal can change places. Use `<` or `>` in the block,
 * not `<=` or `>=`.
 *
 * `aTarget` that is not an array, or `bOrder` that is not a code block,
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * aNumbers[ 1 ] after ASort( aNumbers )        OK
 * aNumbers[ 1 ] after sorting downwards        OK
 * aPeople[ 1 ][ 1 ] after sorting by age       OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AClone(), AEval(), AScan()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aNumbers := { 5, 2, 9, 1 }
   LOCAL aPeople  := { { "Jan", 34 }, { "Anna", 28 }, { "Ewa", 41 } }

   ASort( aNumbers )
   Check( 'aNumbers[ 1 ] after ASort( aNumbers )        ', aNumbers[ 1 ], 1 )

   ASort( aNumbers, , , {| x, y | x > y } )
   Check( 'aNumbers[ 1 ] after sorting downwards        ', aNumbers[ 1 ], 9 )

   ASort( aPeople, , , {| x, y | x[ 2 ] < y[ 2 ] } )
   Check( 'aPeople[ 1 ][ 1 ] after sorting by age       ', aPeople[ 1 ][ 1 ], "Anna" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
