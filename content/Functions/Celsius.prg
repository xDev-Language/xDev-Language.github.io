/*
 * $DOC$
 * $NAME$
 * Celsius()
 *
 * $ONELINER$
 * Convert degrees Fahrenheit to Celsius
 *
 * $SYNTAX$
 * Celsius( nFahrenheit ) --> nCelsius
 *
 * $ARGUMENTS$
 * `nFahrenheit`: a temperature in degrees Fahrenheit.
 *
 * $RETURNS$
 * The temperature in degrees Celsius.
 *
 * $DESCRIPTION$
 * Celsius() calculates `( nFahrenheit - 32 ) * 5 / 9`. Water freezes at 32
 * and boils at 212 degrees Fahrenheit, which is 0 and 100 degrees Celsius.
 *
 * Celsius() is the reverse of Fahrenheit().
 *
 * $NOTES$
 * The result is not rounded. Use Round() to show it.
 *
 * `nFahrenheit` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Celsius( 212 )                OK
 * Round( Celsius( 33.8 ), 6 )   OK
 * Round( Celsius( 338.0 ), 6 )  OK
 * Round( Celsius( 3380.0 ), 6 ) OK
 * Round( Celsius( -33.8 ), 6 )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Fahrenheit(), Round()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Celsius( 212 )                ', Celsius( 212 ), 100 )
   Check( 'Round( Celsius( 33.8 ), 6 )   ', Round( Celsius( 33.8 ), 6 ), 1 )
   Check( 'Round( Celsius( 338.0 ), 6 )  ', Round( Celsius( 338.0 ), 6 ), 170 )
   Check( 'Round( Celsius( 3380.0 ), 6 ) ', Round( Celsius( 3380.0 ), 6 ), 1860 )
   Check( 'Round( Celsius( -33.8 ), 6 )  ', Round( Celsius( -33.8 ), 6 ), -36.555556 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
