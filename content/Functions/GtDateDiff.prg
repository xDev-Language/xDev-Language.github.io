/*
 * $DOC$
 * $NAME$
 * GtDateDiff()
 *
 * $ONELINER$
 * Return the number of days between two dates
 *
 * $SYNTAX$
 * GtDateDiff( dDate1, dDate2 ) --> nDays
 *
 * $ARGUMENTS$
 * `dDate1`: the later date, or the date to count to.
 *
 * `dDate2`: the earlier date, or the date to count from.
 *
 * $RETURNS$
 * A whole number: the days from `dDate2` to `dDate1`. It is positive when
 * `dDate1` is later, negative when it is earlier and 0 when both are the
 * same day. It is also 0 when one of the dates or both are empty.
 *
 * $DESCRIPTION$
 * GtDateDiff() subtracts `dDate2` from `dDate1` and returns the number of
 * days. When both dates are not empty this is the same as
 * `dDate1 - dDate2`.
 *
 * An empty date gives 0 days. The operator - gives a large number of days
 * for an empty date, because an empty date counts as a day far in the past.
 *
 * $NOTES$
 * The prefix Gt does not mean that the function uses the screen.
 * GtDateDiff() works the same with every screen driver and without one,
 * and never raises error 1901.
 *
 * `dDate1` or `dDate2` that is missing or not a date raises argument error
 * 1102.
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
 * GtDateAdd(), Date(), SToD(), DToS(), Empty()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL dFirst := SToD( "20240201" )
   LOCAL dSecond := SToD( "20240301" )

   s_Check( 'February of a leap year             ', GtDateDiff( dSecond, dFirst ), 29 )
   s_Check( 'Swapped dates: negative             ', GtDateDiff( dFirst, dSecond ), -29 )
   s_Check( 'The same day                        ', GtDateDiff( dFirst, dFirst ), 0 )
   s_Check( 'A leap year                         ', GtDateDiff( SToD( "20250101" ), SToD( "20240101" ) ), 366 )
   s_Check( 'The same as the operator -          ', GtDateDiff( dSecond, dFirst ), dSecond - dFirst )
   s_Check( 'Back with GtDateAdd()               ', GtDateAdd( dFirst, GtDateDiff( dSecond, dFirst ) ), dSecond )

   // an empty date gives 0
   s_Check( 'Empty first date                    ', GtDateDiff( SToD( "" ), dFirst ), 0 )
   s_Check( 'Empty second date                   ', GtDateDiff( dFirst, SToD( "" ) ), 0 )
   s_Check( 'Both empty                          ', GtDateDiff( SToD( "" ), SToD( "" ) ), 0 )

   s_Check( 'One date: error 1102                ', s_ErrorCode( {|| GtDateDiff( dFirst ) } ), 1102 )
   s_Check( 'A number: error 1102                ', s_ErrorCode( {|| GtDateDiff( dFirst, 1 ) } ), 1102 )
   s_Check( 'A string: error 1102                ', s_ErrorCode( {|| GtDateDiff( "20240301", dFirst ) } ), 1102 )
   s_Check( 'No arguments: error 1102            ', s_ErrorCode( {|| GtDateDiff() } ), 1102 )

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
