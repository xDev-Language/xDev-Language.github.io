/*
 * $DOC$
 * $NAME$
 * AFill()
 *
 * $ONELINER$
 * Fill an array with a specified value
 *
 * $SYNTAX$
 * AFill( aTarget, expValue, [nStart], [nCount] ) --> aTarget
 *
 * $ARGUMENTS$
 * `aTarget`: the array to fill.
 *
 * `expValue`: the value for the elements. It can have any type.
 *
 * `nStart`: the first element, 1 by default.
 *
 * `nCount`: how many elements. By default all from `nStart`.
 *
 * $RETURNS$
 * `aTarget`.
 *
 * $DESCRIPTION$
 * AFill() puts one value in many elements. The length of the array does not
 * change. `AFill( Array( 4 ), 0 )` makes a new array of zeros in one line.
 *
 * $NOTES$
 * An array given as `expValue` is not copied, so all the elements hold the
 * same array. For a table of zeros fill each row alone.
 *
 * `aTarget` that is not an array, a missing `expValue`, or `nStart` or
 * `nCount` that is not a number, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * aScores[ 4 ]  OK
 * aSeats[ 1 ]   OK
 * aSeats[ 3 ]   OK
 * aSeats[ 4 ]   OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ACopy(), Array(), ASize()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aScores := AFill( Array( 4 ), 0 )
   LOCAL aSeats  := AFill( Array( 5 ), "free" )

   AFill( aSeats, "taken", 2, 2 )

   Check( 'aScores[ 4 ]  ', aScores[ 4 ], 0 )
   Check( 'aSeats[ 1 ]   ', aSeats[ 1 ], "free" )
   Check( 'aSeats[ 3 ]   ', aSeats[ 3 ], "taken" )
   Check( 'aSeats[ 4 ]   ', aSeats[ 4 ], "free" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
