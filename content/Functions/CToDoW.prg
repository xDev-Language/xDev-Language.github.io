/*
 * $DOC$
 * $NAME$
 * CToDoW()
 *
 * $ONELINER$
 * Return the number of a week day from its name
 *
 * $SYNTAX$
 * CToDoW( cDayName ) --> nDayOfWeek
 *
 * $ARGUMENTS$
 * `cDayName`: the English name of a day, or its beginning. Upper and lower
 * case are the same.
 *
 * $RETURNS$
 * The number of the day, from 1 for Sunday to 7 for Saturday. 0 when there
 * is no such day.
 *
 * $DESCRIPTION$
 * CToDoW() reads the name that CDoW() writes. The number is the same as the
 * one from DoW().
 *
 * $NOTES$
 * A beginning that fits two days gives the first of them: `"S"` is Sunday
 * and `"T"` is Tuesday. Give three letters to be sure.
 *
 * `cDayName` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CToDoW( "Monday" ) OK
 * CToDoW( "mon" )    OK
 * CToDoW( "xyz" )    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CDoW(), CToMonth(), DoW(), NToCDoW()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CToDoW( "Monday" ) ', CToDoW( "Monday" ), 2 )
   Check( 'CToDoW( "mon" )    ', CToDoW( "mon" ), 2 )
   Check( 'CToDoW( "xyz" )    ', CToDoW( "xyz" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
