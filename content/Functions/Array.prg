/*
 * $DOC$
 * $NAME$
 * Array()
 *
 * $ONELINER$
 * Create an uninitialized array of specified length
 *
 * $SYNTAX$
 * Array( nElements [, nElements...] ) --> aArray
 *
 * $ARGUMENTS$
 * `nElements`: the number of elements. Each next number adds one dimension.
 *
 * $RETURNS$
 * A new array. All its elements are `NIL`.
 *
 * $DESCRIPTION$
 * `Array( 7 )` makes a list of seven elements. `Array( 3, 4 )` makes a table:
 * an array of three rows, each an array of four elements. Read it as
 * `aTable[ nRow ][ nColumn ]`.
 *
 * Use Array() when the length is known only when the program runs. A short
 * list with known values is simpler as `{ 1, 2, 3 }`.
 *
 * $NOTES$
 * The fraction of a length is cut off. A negative length raises an error.
 *
 * A length that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Len( aDays )         OK
 * aDays[ 1 ]           OK
 * Len( aBoard[ 1 ] )   OK
 * aBoard[ 2 ][ 2 ]     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AAdd(), AFill(), ASize()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aDays  := Array( 7 )
   LOCAL aBoard := Array( 3, 3 )

   aBoard[ 2 ][ 2 ] := "X"

   Check( 'Len( aDays )         ', Len( aDays ), 7 )
   Check( 'aDays[ 1 ]           ', aDays[ 1 ], NIL )
   Check( 'Len( aBoard[ 1 ] )   ', Len( aBoard[ 1 ] ), 3 )
   Check( 'aBoard[ 2 ][ 2 ]     ', aBoard[ 2 ][ 2 ], "X" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
