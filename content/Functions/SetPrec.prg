/*
 * $DOC$
 * $NAME$
 * SetPrec()
 *
 * $ONELINER$
 * Specify the computing precision for trigonometric functions
 *
 * $SYNTAX$
 * SetPrec( nDecimalPlaces ) --> cNullString
 *
 * $ARGUMENTS$
 * `nDecimalPlaces`: a number from 1 to 16.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * SetPrec() stores a number of decimal places. GetPrec() reads it. A number
 * outside 1 to 16 changes nothing.
 *
 * $NOTES$
 * The value does not change the math functions. They always work with the
 * full precision of a number. To shorten a result, use Round().
 *
 * `nDecimalPlaces` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * SetPrec( 10 ) OK
 * GetPrec()     OK
 * SetPrec( 99 ) OK
 * GetPrec()     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * GetPrec(), Round()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'SetPrec( 10 ) ', SetPrec( 10 ), "" )
   Check( 'GetPrec()     ', GetPrec(), 10 )
   Check( 'SetPrec( 99 ) ', SetPrec( 99 ), "" )
   Check( 'GetPrec()     ', GetPrec(), 10 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
