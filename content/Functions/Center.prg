/*
 * $DOC$
 * $NAME$
 * Center()
 *
 * $ONELINER$
 * Return a string for centered display
 *
 * $SYNTAX$
 * Center( cString, [nLength], [cPadChar], [lBothSides] ) --> cCenteredString
 *
 * $ARGUMENTS$
 * `cString`: the string to center.
 *
 * `nLength`: the length to center in, in characters. By default the part of
 * the screen line from the cursor to the right edge.
 *
 * `cPadChar`: the character to pad with. The default is a space.
 *
 * `lBothSides`: `.T.` pads on the right side too. The default is `.F.`.
 *
 * $RETURNS$
 * The string moved to the middle. With `lBothSides` it has `nLength`
 * characters.
 *
 * $DESCRIPTION$
 * Center() first removes spaces and pad characters from both ends and then
 * adds new ones in front. Without `lBothSides` nothing is added behind the
 * text.
 *
 * When the free space does not divide by two, the left side gets one
 * character more.
 *
 * $NOTES$
 * `cPadChar` can be left out: `Center( cString, 10, .T. )`.
 *
 * A text longer than `nLength` is not cut.
 *
 * Without `nLength` a program needs a screen driver.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Center( "xx", 10 )           OK
 * Center( "xx", 10, .T. )      OK
 * Center( "xx     ", 10, .T. ) OK
 * Center( "xx", 10, "." )      OK
 * Center( "xx", 10, ".", .T. ) OK
 * Center( "x", 10, ".", .T. )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * PadC(), PadLeft(), PadRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Center( "xx", 10 )           ', Center( "xx", 10 ), "    xx" )
   Check( 'Center( "xx", 10, .T. )      ', Center( "xx", 10, .T. ), "    xx    " )
   Check( 'Center( "xx     ", 10, .T. ) ', Center( "xx     ", 10, .T. ), "    xx    " )
   Check( 'Center( "xx", 10, "." )      ', Center( "xx", 10, "." ), "....xx" )
   Check( 'Center( "xx", 10, ".", .T. ) ', Center( "xx", 10, ".", .T. ), "....xx...." )
   Check( 'Center( "x", 10, ".", .T. )  ', Center( "x", 10, ".", .T. ), ".....x...." )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
