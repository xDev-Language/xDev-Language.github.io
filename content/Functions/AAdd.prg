/*
 * $DOC$
 * $NAME$
 * AAdd()
 *
 * $ONELINER$
 * Add a new element to the end of an array
 *
 * $SYNTAX$
 * AAdd( aTarget, expValue ) --> Value
 *
 * $ARGUMENTS$
 * `aTarget`: the array that grows.
 *
 * `expValue`: the value of the new element. It can have any type.
 *
 * $RETURNS$
 * `expValue`.
 *
 * $DESCRIPTION$
 * AAdd() makes the array one element longer and puts the value in the new
 * last element. It is the usual way to build a list whose length is not
 * known at the start: begin with `{}` and add.
 *
 * An array given as the value becomes one element, so
 * `AAdd( aPeople, { "Anna", 28 } )` adds one row to a table.
 *
 * $NOTES$
 * The added array is not copied. `aTarget` keeps the same array that the
 * program has. AClone() makes a copy.
 *
 * `aTarget` that is not an array, or a missing `expValue`, raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Len( aShopping )            OK
 * aShopping[ 2 ]              OK
 * AAdd( aShopping, "eggs" )   OK
 * ATail( aShopping )          OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AIns(), ASize(), ATail()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aShopping := {}

   AAdd( aShopping, "bread" )
   AAdd( aShopping, "milk" )

   Check( 'Len( aShopping )            ', Len( aShopping ), 2 )
   Check( 'aShopping[ 2 ]              ', aShopping[ 2 ], "milk" )
   Check( 'AAdd( aShopping, "eggs" )   ', AAdd( aShopping, "eggs" ), "eggs" )
   Check( 'ATail( aShopping )          ', ATail( aShopping ), "eggs" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
