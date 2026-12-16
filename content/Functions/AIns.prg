/*
 * $DOC$
 * $NAME$
 * AIns()
 *
 * $ONELINER$
 * Insert a NIL element into an array
 *
 * $SYNTAX$
 * AIns( aTarget, nPosition, [xValue], [lAutoSize] ) --> aTarget
 *
 * $ARGUMENTS$
 * `aTarget`: the array to change.
 *
 * `nPosition`: the place of the new element, from 1.
 *
 * `xValue`: the value of the new element, `NIL` by default.
 *
 * `lAutoSize`: `.T.` makes the array one element longer. The default is
 * `.F.`.
 *
 * $RETURNS$
 * `aTarget`.
 *
 * $DESCRIPTION$
 * AIns() puts a new element at `nPosition` and moves the next ones one place
 * down. Without `lAutoSize` the length stays the same and the last element
 * is lost. With `.T.` nothing is lost.
 *
 * $NOTES$
 * With `lAutoSize` the position can also be one past the end. The new
 * element is then the last one. Any other position outside the array changes
 * nothing.
 *
 * `aTarget` that is not an array, or `nPosition` that is not a number,
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * aQueue[ 2 ] after AIns( aQueue, 2 )             OK
 * aQueue[ 3 ] after AIns( aQueue, 2 )             OK
 * Len( aQueue )                                   OK
 * Len( aTeam ) after AIns( aTeam, 2, "Ewa", .T. ) OK
 * aTeam[ 2 ]                                      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AAdd(), ADel(), ASize()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aQueue := { "Anna", "Ewa", "Jan" }
   LOCAL aTeam  := { "Anna", "Jan" }

   AIns( aQueue, 2 )
   Check( 'aQueue[ 2 ] after AIns( aQueue, 2 )             ', aQueue[ 2 ], NIL )
   Check( 'aQueue[ 3 ] after AIns( aQueue, 2 )             ', aQueue[ 3 ], "Ewa" )
   Check( 'Len( aQueue )                                   ', Len( aQueue ), 3 )

   AIns( aTeam, 2, "Ewa", .T. )
   Check( 'Len( aTeam ) after AIns( aTeam, 2, "Ewa", .T. ) ', Len( aTeam ), 3 )
   Check( 'aTeam[ 2 ]                                      ', aTeam[ 2 ], "Ewa" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
