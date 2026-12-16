/*
 * $DOC$
 * $NAME$
 * ASize()
 *
 * $ONELINER$
 * Grow or shrink an array
 *
 * $SYNTAX$
 * ASize( aTarget, nLength ) --> aTarget
 *
 * $ARGUMENTS$
 * `aTarget`: the array to change.
 *
 * `nLength`: the new number of elements. A negative number means 0.
 *
 * $RETURNS$
 * `aTarget`.
 *
 * $DESCRIPTION$
 * ASize() adds or removes elements at the end. New elements are `NIL`. The
 * elements that stay keep their values.
 *
 * `ASize( aList, 0 )` empties the array that other variables hold too.
 * `aList := {}` gives only this variable a new array.
 *
 * $NOTES$
 * `aTarget` that is not an array, or `nLength` that is not a number, raises
 * an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Len( aList ) after ASize( aList, 5 ) OK
 * aList[ 5 ]                           OK
 * Len( aList ) after ASize( aList, 2 ) OK
 * aList[ 2 ]                           OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AAdd(), ADel(), AIns(), Array()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aList := { "a", "b", "c" }

   ASize( aList, 5 )
   Check( 'Len( aList ) after ASize( aList, 5 ) ', Len( aList ), 5 )
   Check( 'aList[ 5 ]                           ', aList[ 5 ], NIL )

   ASize( aList, 2 )
   Check( 'Len( aList ) after ASize( aList, 2 ) ', Len( aList ), 2 )
   Check( 'aList[ 2 ]                           ', aList[ 2 ], "b" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
