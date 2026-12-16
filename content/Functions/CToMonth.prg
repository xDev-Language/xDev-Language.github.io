/*
 * $DOC$
 * $NAME$
 * CToMonth()
 *
 * $ONELINER$
 * Return the number of a month from its name
 *
 * $SYNTAX$
 * CToMonth( cMonthName ) --> nMonth
 *
 * $ARGUMENTS$
 * `cMonthName`: the English name of a month, or its beginning. Upper and
 * lower case are the same.
 *
 * $RETURNS$
 * The number of the month, from 1 to 12. 0 when there is no such month.
 *
 * $DESCRIPTION$
 * CToMonth() reads the name that CMonth() writes.
 *
 * $NOTES$
 * A beginning that fits two months gives the first of them: `"J"` is January
 * and `"Ma"` is March. Give three letters to be sure.
 *
 * `cMonthName` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CToMonth( "November" ) OK
 * CToMonth( "JUL" )      OK
 * CToMonth( "xyz" )      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CMonth(), CToDoW(), Month(), NToCMonth()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CToMonth( "November" ) ', CToMonth( "November" ), 11 )
   Check( 'CToMonth( "JUL" )      ', CToMonth( "JUL" ), 7 )
   Check( 'CToMonth( "xyz" )      ', CToMonth( "xyz" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
