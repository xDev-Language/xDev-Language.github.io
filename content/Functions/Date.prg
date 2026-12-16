/*
 * $DOC$
 * $NAME$
 * Date()
 *
 * $ONELINER$
 * Return the system date, or the date of a year, month and day
 *
 * $SYNTAX$
 * Date() --> dToday
 * Date( nYear, nMonth, nDay ) --> dDate
 *
 * $ARGUMENTS$
 * `nYear`: the year, such as 2026.
 * `nMonth`: the month, from 1 to 12.
 * `nDay`: the day of the month.
 *
 * $RETURNS$
 * A value of type DATE.
 *
 * $DESCRIPTION$
 * Without arguments Date() returns the current date of the computer.
 *
 * With three numbers it makes the date of that year, month and day. A day
 * or a month past its end carries over: Date( 2026, 2, 30 ) is 2 March
 * 2026 and Date( 2026, 13, 1 ) is 1 January 2027. Use this form instead
 * of converting a text, because it does not depend on SET DATE.
 *
 * $NOTES$
 * Dates can be compared and a number of days can be added to or
 * subtracted from them. The difference of two dates is the number of days
 * between them.
 *
 * With arguments, all three are required. An argument that is missing or
 * not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DToS(), SToD(), BoM(), BoY(), EoM()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL dDay := Date( 2026, 12, 15 )

   s_Check( 'ValType( Date() )                ', ValType( Date() ), "D" )
   s_Check( 'Date() > Date( 2000, 1, 1 )      ', Date() > Date( 2000, 1, 1 ), .T. )
   s_Check( 'DToS( dDay )                     ', DToS( dDay ), "20261215" )
   s_Check( 'DToS( dDay + 20 )                ', DToS( dDay + 20 ), "20270104" )
   s_Check( 'Date( 2027, 1, 1 ) - dDay        ', Date( 2027, 1, 1 ) - dDay, 17 )
   s_Check( 'DToS( Date( 2026, 2, 30 ) )      ', DToS( Date( 2026, 2, 30 ) ), "20260302" )
   s_Check( 'DToS( Date( 2026, 13, 1 ) )      ', DToS( Date( 2026, 13, 1 ) ), "20270101" )
   s_Check( 'DToS( Date( 2024, 2, 29 ) )      ', DToS( Date( 2024, 2, 29 ) ), "20240229" )
   s_Check( 'Date( 2026, 1 ): expected error  ', s_Fails( {|| Date( 2026, 1 ) } ), .T. )
   s_Check( 'Date( "2026", 1, 1 ): error      ', s_Fails( {|| Date( "2026", 1, 1 ) } ), .T. )

RETURN

STATIC FUNCTION s_Fails( bAction )

   LOCAL lFailed := .F.
   LOCAL bError := ErrorBlock( {| oError | Break( oError ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER
      lFailed := .T.
   ENDSEQUENCE
   ErrorBlock( bError )

RETURN lFailed

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
