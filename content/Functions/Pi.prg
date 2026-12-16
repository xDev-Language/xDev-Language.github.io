/*
 * $DOC$
 * $NAME$
 * Pi()
 *
 * $ONELINER$
 * Return the mathematical constant pi
 *
 * $SYNTAX$
 * Pi( ) --> nPi
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number pi, 3.14159265358979.
 *
 * $DESCRIPTION$
 * Pi is the length of a circle divided by its width. The area of a circle is
 * `Pi() * nRadius ^ 2` and its length is `2 * Pi() * nRadius`.
 *
 * In radians Pi() is the angle of 180 degrees.
 *
 * $NOTES$
 * The number is rounded to about 16 digits, so compare results after
 * Round().
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Round( Pi(), 6 )               OK
 * Round( Pi() * nRadius ^ 2, 6 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Cos(), DToR(), RToD(), Sin()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nRadius := 2

   Check( 'Round( Pi(), 6 )               ', Round( Pi(), 6 ), 3.141593 )
   Check( 'Round( Pi() * nRadius ^ 2, 6 ) ', Round( Pi() * nRadius ^ 2, 6 ), 12.566371 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
