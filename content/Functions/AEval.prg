/*
 * $DOC$
 * $NAME$
 * AEval()
 *
 * $ONELINER$
 * Execute a code block for each element in an array
 *
 * $SYNTAX$
 * AEval( aArray, bBlock, [nStart], [nCount] ) --> aArray
 *
 * $ARGUMENTS$
 * `aArray`: the array to go through.
 *
 * `bBlock`: the code block to run for each element. It gets the value and
 * the position of the element.
 *
 * `nStart`: the first element, 1 by default.
 *
 * `nCount`: how many elements. By default all from `nStart`.
 *
 * $RETURNS$
 * `aArray`.
 *
 * $DESCRIPTION$
 * AEval() runs the block once for each element, from the first to the last.
 * The value the block returns is not used.
 *
 * To change the array, use the position:
 * `AEval( aPrices, {| nPrice, nPos | aPrices[ nPos ] := nPrice * 2 } )`. A
 * new value given to `nPrice` alone does not go into the array.
 *
 * $NOTES$
 * FOR EACH does the same with ordinary statements and can be left with EXIT.
 *
 * `aArray` that is not an array, or `bBlock` that is not a code block,
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * nTotal                         OK
 * cList                          OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AScan(), ASort(), Eval()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aPrices := { 4.50, 3.20, 8.99 }
   LOCAL nTotal  := 0
   LOCAL cList   := ""

   AEval( aPrices, {| nPrice | nTotal += nPrice } )
   Check( 'nTotal                         ', nTotal, 16.69 )

   AEval( { "a", "b", "c" }, {| cItem, nPos | cList += Str( nPos, 1 ) + cItem } )
   Check( 'cList                          ', cList, "1a2b3c" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
