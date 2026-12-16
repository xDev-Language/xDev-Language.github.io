/*
 * $DOC$
 * $NAME$
 * AddMonth()
 *
 * $ONELINER$
 * Shift a date by a number of calendar months
 *
 * $SYNTAX$
 * AddMonth( [dDate,] nMonths ) --> dShifted
 *
 * $ARGUMENTS$
 * `dDate`: the date to shift. Without it AddMonth() shifts today, the
 * date of Date().
 * `nMonths`: the number of months to add. A negative number goes back in
 * time. The fraction of the number is dropped, so 1.9 adds one month.
 *
 * $RETURNS$
 * The date `nMonths` calendar months after `dDate`, or before it for a
 * negative `nMonths`.
 *
 * $DESCRIPTION$
 * AddMonth() changes the month and, when needed, the year of the date and
 * keeps its day. 15 December 2026 plus one month is 15 January 2027, and
 * 15 January 2026 minus one month is 15 December 2025.
 *
 * When the day does not exist in the new month, the result is the last
 * day of that month. 31 January 2026 plus one month is 28 February 2026,
 * and 31 January 2024 plus one month is 29 February 2024. 31 March 2026
 * minus one month is 28 February 2026. 29 February 2024 plus 12 months is
 * 28 February 2025.
 *
 * The day is never moved to the end of the month. 28 February 2026 plus
 * one month is 28 March 2026, not 31 March. EoM() gives the last day of a
 * month when that is needed.
 *
 * When the first argument is a number, it is `nMonths` and the date is
 * today. In this form a second argument is ignored. AddMonth( 0 ) is the
 * same as Date().
 *
 * AddMonth() does not depend on SET DATE, SET CENTURY or SET EPOCH.
 *
 * $NOTES$
 * The empty date is not treated in a special way. AddMonth( SToD( "" ), 0 )
 * gives the empty date, but with any other `nMonths` the result is a date
 * that is not empty. Test the date with Empty() first when it can be empty.
 *
 * An argument error, code 1102, is raised when the first argument is
 * missing or is neither a date nor a number, when `dDate` is given without
 * `nMonths` or `nMonths` is not a number, and when the year of the result
 * falls outside the range of a 32-bit integer.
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
 * BoM(), EoM(), Month(), Year(), Date(), SToD(), DToS()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'AddMonth( 15 Dec 2026, 1 )          ', DToS( AddMonth( SToD( "20261215" ), 1 ) ), "20270115" )
   s_Check( 'AddMonth( 15 Jan 2026, -1 )         ', DToS( AddMonth( SToD( "20260115" ), -1 ) ), "20251215" )
   s_Check( 'AddMonth( 15 Jan 2026, -13 )        ', DToS( AddMonth( SToD( "20260115" ), -13 ) ), "20241215" )
   s_Check( 'AddMonth( 15 Dec 2026, -12 )        ', DToS( AddMonth( SToD( "20261215" ), -12 ) ), "20251215" )
   s_Check( 'AddMonth( 15 Dec 2026, 25 )         ', DToS( AddMonth( SToD( "20261215" ), 25 ) ), "20290115" )
   s_Check( 'AddMonth( 31 Jan 2026, 1 )          ', DToS( AddMonth( SToD( "20260131" ), 1 ) ), "20260228" )
   s_Check( 'AddMonth( 31 Jan 2024, 1 ) leap     ', DToS( AddMonth( SToD( "20240131" ), 1 ) ), "20240229" )
   s_Check( 'AddMonth( 31 Mar 2026, -1 )         ', DToS( AddMonth( SToD( "20260331" ), -1 ) ), "20260228" )
   s_Check( 'AddMonth( 29 Feb 2024, 12 )         ', DToS( AddMonth( SToD( "20240229" ), 12 ) ), "20250228" )
   s_Check( 'AddMonth( 28 Feb 2026, 1 )          ', DToS( AddMonth( SToD( "20260228" ), 1 ) ), "20260328" )
   s_Check( 'AddMonth( 31 Jan 2026, 1.9 )        ', DToS( AddMonth( SToD( "20260131" ), 1.9 ) ), "20260228" )
   s_Check( 'AddMonth( 15 Dec 2026, 0 )          ', DToS( AddMonth( SToD( "20261215" ), 0 ) ), "20261215" )
   s_Check( 'AddMonth( 0 ) is today              ', AddMonth( 0 ) == Date(), .T. )
   s_Check( 'AddMonth( 1 ) gives a date          ', ValType( AddMonth( 1 ) ), "D" )
   s_Check( 'AddMonth( dDate ): expected error   ', s_ErrorCode( {|| AddMonth( SToD( "20261215" ) ) } ), 1102 )
   s_Check( 'AddMonth( "1" ): expected error     ', s_ErrorCode( {|| AddMonth( "1" ) } ), 1102 )
   s_Check( 'AddMonth(): expected error          ', s_ErrorCode( {|| AddMonth() } ), 1102 )
   s_Check( 'Year out of range: expected error   ', s_ErrorCode( {|| AddMonth( SToD( "20261215" ), 99999999999 ) } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
