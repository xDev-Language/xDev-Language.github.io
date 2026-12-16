/*
 * $DOC$
 * $NAME$
 * GtDateAdd()
 *
 * $ONELINER$
 * Move a date by a number of days
 *
 * $SYNTAX$
 * GtDateAdd( dDate, nDays ) --> dResult
 *
 * $ARGUMENTS$
 * `dDate`: the date to start from. An empty date is allowed.
 *
 * `nDays`: the number of days to add. A negative number moves the date
 * back. A number with decimals is cut to a whole number toward zero, so
 * 1.9 adds one day and -1.9 takes one day away.
 *
 * $RETURNS$
 * The date `nDays` days after `dDate`, or an empty date when `dDate` is
 * empty.
 *
 * $DESCRIPTION$
 * GtDateAdd() adds `nDays` days to `dDate` and returns the new date. For
 * a date that is not empty this is the same as `dDate + nDays`.
 *
 * Two things differ from the operator +:
 *
 * - An empty date stays empty, whatever `nDays` is. The operator + gives
 *   a date far in the past for an empty date.
 * - GtDateAdd() does not check the result. A result after 31.12.9999 or
 *   before the first day of the date count is returned without an error,
 *   and the other date functions cannot read it. The operator + raises an
 *   error there.
 *
 * $NOTES$
 * The prefix Gt does not mean that the function uses the screen.
 * GtDateAdd() works the same with every screen driver and without one,
 * and never raises error 1901.
 *
 * `dDate` that is missing or not a date and `nDays` that is missing or
 * not a number raise argument error 1102.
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
 * GtDateDiff(), Date(), SToD(), DToS(), Empty()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL dDate := SToD( "20240228" )

   s_Check( 'One day: a leap day                 ', GtDateAdd( dDate, 1 ), SToD( "20240229" ) )
   s_Check( 'Two days: the next month            ', GtDateAdd( dDate, 2 ), SToD( "20240301" ) )
   s_Check( 'Back to the previous year           ', GtDateAdd( dDate, -59 ), SToD( "20231231" ) )
   s_Check( 'Zero days                           ', GtDateAdd( dDate, 0 ), dDate )
   s_Check( 'The same as the operator +          ', GtDateAdd( dDate, 400 ), dDate + 400 )

   // decimals are cut toward zero
   s_Check( '1.9 days add one day                ', GtDateAdd( dDate, 1.9 ), SToD( "20240229" ) )
   s_Check( '-1.9 days take one day away         ', GtDateAdd( dDate, -1.9 ), SToD( "20240227" ) )

   // an empty date stays empty
   s_Check( 'Empty date: still a date            ', ValType( GtDateAdd( SToD( "" ), 10 ) ), "D" )
   s_Check( 'Empty date: still empty             ', Empty( GtDateAdd( SToD( "" ), 10 ) ), .T. )

   s_Check( 'No nDays: error 1102                ', s_ErrorCode( {|| GtDateAdd( dDate ) } ), 1102 )
   s_Check( 'String nDays: error 1102            ', s_ErrorCode( {|| GtDateAdd( dDate, "1" ) } ), 1102 )
   s_Check( 'String dDate: error 1102            ', s_ErrorCode( {|| GtDateAdd( "20240228", 1 ) } ), 1102 )
   s_Check( 'Swapped arguments: error 1102       ', s_ErrorCode( {|| GtDateAdd( 1, dDate ) } ), 1102 )
   s_Check( 'No arguments: error 1102            ', s_ErrorCode( {|| GtDateAdd() } ), 1102 )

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
