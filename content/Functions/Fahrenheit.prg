/*
 * $DOC$
 * $NAME$
 * Fahrenheit()
 *
 * $ONELINER$
 * Convert degrees Celsius to Fahrenheit
 *
 * $SYNTAX$
 * Fahrenheit( nCelsius ) --> nFahrenheit
 *
 * $ARGUMENTS$
 * `nCelsius`: a temperature in degrees Celsius.
 *
 * $RETURNS$
 * The temperature in degrees Fahrenheit.
 *
 * $DESCRIPTION$
 * Fahrenheit() calculates `nCelsius * 9 / 5 + 32`. Water freezes at 0 and
 * boils at 100 degrees Celsius, which is 32 and 212 degrees Fahrenheit.
 *
 * Fahrenheit() is the reverse of Celsius().
 *
 * $NOTES$
 * The result is not rounded. Use Round() to show it.
 *
 * `nCelsius` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Fahrenheit( 12.5 )   OK
 * Fahrenheit( 125.0 )  OK
 * Fahrenheit( 1250.0 ) OK
 * Fahrenheit( -155.0 ) OK
 * Fahrenheit( 100 )    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Celsius(), Round()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Fahrenheit( 12.5 )   ', Fahrenheit( 12.5 ), 54.5 )
   Check( 'Fahrenheit( 125.0 )  ', Fahrenheit( 125.0 ), 257 )
   Check( 'Fahrenheit( 1250.0 ) ', Fahrenheit( 1250.0 ), 2282 )
   Check( 'Fahrenheit( -155.0 ) ', Fahrenheit( -155.0 ), -247 )
   Check( 'Fahrenheit( 100 )    ', Fahrenheit( 100 ), 212 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
