/*
 * $DOC$
 * $NAME$
 * ADel()
 *
 * $ONELINER$
 * Delete an array element
 *
 * $SYNTAX$
 * ADel( aTarget, nPosition, [lAutoSize] ) --> aTarget
 *
 * $ARGUMENTS$
 * `aTarget`: the array to change.
 *
 * `nPosition`: the number of the element to delete, from 1.
 *
 * `lAutoSize`: `.T.` makes the array one element shorter. The default is
 * `.F.`.
 *
 * $RETURNS$
 * `aTarget`.
 *
 * $DESCRIPTION$
 * ADel() removes one element and moves the next ones one place up. Without
 * `lAutoSize` the length stays the same and the last element becomes `NIL`.
 * With `.T.` the empty place at the end is gone.
 *
 * $NOTES$
 * A position outside the array changes nothing.
 *
 * `aTarget` that is not an array, or `nPosition` that is not a number,
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * aColors[ 2 ] after ADel( aColors, 2 )      OK
 * aColors[ 3 ] after ADel( aColors, 2 )      OK
 * Len( aColors )                             OK
 * Len( aDays ) after ADel( aDays, 1, .T. )   OK
 * aDays[ 1 ]                                 OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AIns(), ASize()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aColors := { "red", "green", "blue" }
   LOCAL aDays   := { "Mon", "Tue", "Wed" }

   ADel( aColors, 2 )
   Check( 'aColors[ 2 ] after ADel( aColors, 2 )      ', aColors[ 2 ], "blue" )
   Check( 'aColors[ 3 ] after ADel( aColors, 2 )      ', aColors[ 3 ], NIL )
   Check( 'Len( aColors )                             ', Len( aColors ), 3 )

   ADel( aDays, 1, .T. )
   Check( 'Len( aDays ) after ADel( aDays, 1, .T. )   ', Len( aDays ), 2 )
   Check( 'aDays[ 1 ]                                 ', aDays[ 1 ], "Tue" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
