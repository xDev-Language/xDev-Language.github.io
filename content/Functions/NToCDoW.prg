/*
 * $DOC$
 * $NAME$
 * NToCDoW()
 *
 * $ONELINER$
 * Convert a numeric week day to its name
 *
 * $SYNTAX$
 * NToCDoW( nDayOfWeek ) --> cDayName
 *
 * $ARGUMENTS$
 * `nDayOfWeek`: the number of a day, from 1 for Sunday to 7 for Saturday.
 *
 * $RETURNS$
 * The English name of the day. An empty string for any other number.
 *
 * $DESCRIPTION$
 * NToCDoW() names the number that DoW() gives. For a date CDoW() gives the
 * name at once.
 *
 * $NOTES$
 * `nDayOfWeek` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * NToCDoW( 1 ) OK
 * NToCDoW( 2 ) OK
 * NToCDoW( 8 ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CDoW(), CToDoW(), DoW(), NToCMonth()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'NToCDoW( 1 ) ', NToCDoW( 1 ), "Sunday" )
   Check( 'NToCDoW( 2 ) ', NToCDoW( 2 ), "Monday" )
   Check( 'NToCDoW( 8 ) ', NToCDoW( 8 ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
