/*
 * $DOC$
 * $NAME$
 * GetPrec()
 *
 * $ONELINER$
 * Return the computing precision for trigonometric functions
 *
 * $SYNTAX$
 * GetPrec( ) --> nDecimalPlaces
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of decimal places set with SetPrec(), 16 at the start.
 *
 * $DESCRIPTION$
 * GetPrec() reads the value that SetPrec() stores.
 *
 * $NOTES$
 * The value does not change the math functions. They always work with the
 * full precision of a number. GetPrec() is here for older programs.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * GetPrec()     OK
 * SetPrec( 10 ) OK
 * GetPrec()     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Round(), SetPrec()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'GetPrec()     ', GetPrec(), 16 )
   Check( 'SetPrec( 10 ) ', SetPrec( 10 ), "" )
   Check( 'GetPrec()     ', GetPrec(), 10 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
