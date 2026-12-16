/*
 * $DOC$
 * $NAME$
 * AClone()
 *
 * $ONELINER$
 * Duplicate a nested or multidimensional array
 *
 * $SYNTAX$
 * AClone( aSource ) --> aDuplicate
 *
 * $ARGUMENTS$
 * `aSource`: the array to copy.
 *
 * $RETURNS$
 * A new array with the same values.
 *
 * $DESCRIPTION$
 * `aSame := aPrices` does not make a second array. Both variables hold the
 * same one, and a change through one is seen through the other. AClone()
 * makes a separate array.
 *
 * The arrays inside are copied too, on every level. An array that holds
 * itself is also copied correctly.
 *
 * $NOTES$
 * Objects in the array are not copied. The new array holds the same objects.
 *
 * ACopy() copies only one level, into an array that already exists.
 *
 * `aSource` that is not an array raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * aPrices[ 1 ] after a change in aCopy      OK
 * aPrices[ 3 ][ 1 ] after a change in aCopy OK
 * aPrices[ 1 ] after a change in aSame      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ACopy(), Array()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aPrices := { 10, 20, { 30, 40 } }
   LOCAL aCopy   := AClone( aPrices )
   LOCAL aSame   := aPrices

   aCopy[ 1 ]      := 99
   aCopy[ 3 ][ 1 ] := 99

   Check( 'aPrices[ 1 ] after a change in aCopy      ', aPrices[ 1 ], 10 )
   Check( 'aPrices[ 3 ][ 1 ] after a change in aCopy ', aPrices[ 3 ][ 1 ], 30 )

   aSame[ 1 ] := 99

   Check( 'aPrices[ 1 ] after a change in aSame      ', aPrices[ 1 ], 99 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
