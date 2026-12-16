/*
 * $DOC$
 * $NAME$
 * NToCMonth()
 *
 * $ONELINER$
 * Convert a numeric month to its name
 *
 * $SYNTAX$
 * NToCMonth( nMonth ) --> cMonthName
 *
 * $ARGUMENTS$
 * `nMonth`: the number of a month, from 1 to 12.
 *
 * $RETURNS$
 * The English name of the month. An empty string for any other number.
 *
 * $DESCRIPTION$
 * NToCMonth() names a month without a date, for example in the heading of a
 * table with twelve columns. For a date CMonth() gives the name at once.
 *
 * $NOTES$
 * `nMonth` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * NToCMonth( 11 ) OK
 * NToCMonth( 13 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CMonth(), CToMonth(), Month(), NToCDoW()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'NToCMonth( 11 ) ', NToCMonth( 11 ), "November" )
   Check( 'NToCMonth( 13 ) ', NToCMonth( 13 ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
