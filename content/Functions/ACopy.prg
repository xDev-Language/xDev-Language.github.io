/*
 * $DOC$
 * $NAME$
 * ACopy()
 *
 * $ONELINER$
 * Copy elements from one array to another
 *
 * $SYNTAX$
 * ACopy( aSource, aTarget, [nStart], [nCount], [nTargetPos] ) --> aTarget
 *
 * $ARGUMENTS$
 * `aSource`: the array to copy from.
 *
 * `aTarget`: the array to copy into. It must already exist.
 *
 * `nStart`: the first element to copy, 1 by default.
 *
 * `nCount`: how many elements to copy. By default all from `nStart`.
 *
 * `nTargetPos`: the place of the first copied element in `aTarget`, 1 by
 * default.
 *
 * $RETURNS$
 * `aTarget`.
 *
 * $DESCRIPTION$
 * ACopy() writes elements of one array over elements of another one. The
 * length of `aTarget` does not change. Elements that do not fit are not
 * copied.
 *
 * $NOTES$
 * Only one level is copied. An array inside `aSource` is then shared by both
 * arrays. AClone() copies all levels.
 *
 * `aSource` or `aTarget` that is not an array, or another argument that is
 * not a number, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * aTarget[ 5 ] after ACopy( aSource, aTarget ) OK
 * aPart after ACopy( aSource, aPart, 2, 3, 1 ) OK
 * aTail after ACopy( aSource, aTail, NIL, NIL, 4 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AClone(), AFill(), ASize()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aSource := { 1, 2, 3, 4, 5 }
   LOCAL aTarget := Array( 5 )
   LOCAL aPart   := { 0, 0, 0, 0, 0 }
   LOCAL aTail   := { 0, 0, 0, 0, 0 }

   ACopy( aSource, aTarget )
   Check( 'aTarget[ 5 ] after ACopy( aSource, aTarget ) ', aTarget[ 5 ], 5 )

   ACopy( aSource, aPart, 2, 3, 1 )
   Check( 'aPart after ACopy( aSource, aPart, 2, 3, 1 ) ', ;
          Str( aPart[ 1 ], 1 ) + Str( aPart[ 2 ], 1 ) + Str( aPart[ 3 ], 1 ) + Str( aPart[ 4 ], 1 ), "2340" )

   ACopy( aSource, aTail, NIL, NIL, 4 )
   Check( 'aTail after ACopy( aSource, aTail, NIL, NIL, 4 ) ', Str( aTail[ 4 ], 1 ) + Str( aTail[ 5 ], 1 ), "12" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
