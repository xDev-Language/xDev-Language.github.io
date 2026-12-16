/*
 * $DOC$
 * $NAME$
 * ATail()
 *
 * $ONELINER$
 * Return the highest numbered element of an array
 *
 * $SYNTAX$
 * ATail( aArray ) --> Element
 *
 * $ARGUMENTS$
 * `aArray`: the array to read.
 *
 * $RETURNS$
 * The last element. `NIL` for an empty array.
 *
 * $DESCRIPTION$
 * ATail( aArray ) is the same as `aArray[ Len( aArray ) ]`, but it is safe
 * for an empty array. The array does not change.
 *
 * $NOTES$
 * `aArray` that is not an array raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ATail( aHistory )   OK
 * ATail( {} )         OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AAdd(), Len()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aHistory := { "open", "edit", "save" }

   Check( 'ATail( aHistory )   ', ATail( aHistory ), "save" )
   Check( 'ATail( {} )         ', ATail( {} ), NIL )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
