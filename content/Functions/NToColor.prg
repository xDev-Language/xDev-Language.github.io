/*
 * $DOC$
 * $NAME$
 * NToColor()
 *
 * $ONELINER$
 * Convert a numeric color attribute to a color string
 *
 * $SYNTAX$
 * NToColor( nColor, [lAsChar] ) --> cColor
 *
 * $ARGUMENTS$
 * `nColor`: the color as a number from 0 to 255, as ColorToN() gives it.
 *
 * `lAsChar`: `.T.` gives the color in letters, `.F.` or without it in
 * numbers.
 *
 * $RETURNS$
 * The color as a string. An empty string for `nColor` less than 0 or
 * greater than 255.
 *
 * $DESCRIPTION$
 * NToColor() turns the number of a color back into a string that
 * SetColor() and the other screen functions take.
 *
 * Without `lAsChar` the foreground and the background are two numbers of
 * two digits: 31 is `"15/01"`. The foreground is from 0 to 15. The
 * background is from 0 to 15 as well, and a number from 8 up is the
 * background with `*`.
 *
 * With `lAsChar` the colors are letters, with `+` after a bright
 * foreground and `*` after a bright or blinking background: 31 is
 * `"W+/B"`, 159 is `"W+/B*"`. This form is the same as in the result of
 * SetColor().
 *
 * NToColor() is the reverse of ColorToN().
 *
 * $NOTES$
 * NToColor() needs no screen driver.
 *
 * `nColor` that is not a number, and `lAsChar` that is not a logical
 * value, raise an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * NToColor( 7 )                        OK
 * NToColor( 116 )                      OK
 * NToColor( 31, .T. )                  OK
 * NToColor( ColorToN( "GR+/R" ), .T. ) OK
 * NToColor( 380 )                      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ColorToN(), SetColor()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'NToColor( 7 )                        ', NToColor( 7 ), "07/00" )
   Check( 'NToColor( 116 )                      ', NToColor( 116 ), "04/07" )
   Check( 'NToColor( 31, .T. )                  ', NToColor( 31, .T. ), "W+/B" )
   Check( 'NToColor( ColorToN( "GR+/R" ), .T. ) ', NToColor( ColorToN( "GR+/R" ), .T. ), "GR+/R" )
   Check( 'NToColor( 380 )                      ', NToColor( 380 ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
