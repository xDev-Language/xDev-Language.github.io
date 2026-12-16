/*
 * $DOC$
 * $NAME$
 * LToN()
 *
 * $ONELINER$
 * Convert a logical value to a numeric value
 *
 * $SYNTAX$
 * LToN( [lLogic] ) --> nLogic
 *
 * $ARGUMENTS$
 * `lLogic`: a logical value. The default is `.F.`.
 *
 * $RETURNS$
 * 1 for `.T.` and 0 for `.F.`.
 *
 * $DESCRIPTION$
 * LToN() puts a condition into a calculation: `365 + LToN( lLeapYear )`.
 * Adding the results counts how many conditions are true.
 *
 * $NOTES$
 * `lLogic` that is not a logical value raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * LToN()                  OK
 * LToN( .F. )             OK
 * LToN( .T. )             OK
 * 365 + LToN( lLeapYear ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * LToC()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lLeapYear := .T.

   Check( 'LToN()                  ', LToN(), 0 )
   Check( 'LToN( .F. )             ', LToN( .F. ), 0 )
   Check( 'LToN( .T. )             ', LToN( .T. ), 1 )
   Check( '365 + LToN( lLeapYear ) ', 365 + LToN( lLeapYear ), 366 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
