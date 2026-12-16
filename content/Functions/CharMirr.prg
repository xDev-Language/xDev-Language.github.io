/*
 * $DOC$
 * $NAME$
 * CharMirr()
 *
 * $ONELINER$
 * Reverse the order of the characters in a string
 *
 * $SYNTAX$
 * CharMirr( cString, [lNoSpaces] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to turn around.
 *
 * `lNoSpaces`: `.T.` leaves the spaces at the end where they are. The
 * default is `.F.`.
 *
 * $RETURNS$
 * The string read from the end to the beginning.
 *
 * $DESCRIPTION$
 * CharMirr() helps to look for something at the end of a string: an index on
 * the reversed text finds all the names that end in the same way. Such a
 * field has spaces at its end, so use `lNoSpaces`.
 *
 * $NOTES$
 * The order of the characters changes, not of the bytes, so letters outside
 * ASCII are safe.
 *
 * `cString` that is not a string, or `lNoSpaces` that is not a logical
 * value, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharMirr( "xDev" )         OK
 * CharMirr( "abc  " )        OK
 * CharMirr( "abc  ", .T. )   OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharSwap()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharMirr( "xDev" )         ', CharMirr( "xDev" ), "veDx" )
   Check( 'CharMirr( "abc  " )        ', CharMirr( "abc  " ), "  cba" )
   Check( 'CharMirr( "abc  ", .T. )   ', CharMirr( "abc  ", .T. ), "cba  " )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
