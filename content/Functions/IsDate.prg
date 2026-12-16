/*
 * $DOC$
 * $NAME$
 * IsDate()
 *
 * $ONELINER$
 * Test if a value is a date
 *
 * $SYNTAX$
 * IsDate( xValue ) --> lIsDate
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * .T. when `xValue` is a date, otherwise .F.
 *
 * $DESCRIPTION$
 * IsDate() checks the type of `xValue`, not its contents. Every date gives
 * .T., also an empty date such as the result of `CToD( "" )`.
 *
 * xDev has one date type. It holds a day without a time of day. There is no
 * separate date and time type.
 *
 * A string that looks like a date, such as the result of DToS() or
 * `"2026-01-01"`, is a string and gives .F. A number, a logical value, an
 * array, an object, NIL and the other types also give .F.
 *
 * `IsDate( xValue )` gives the same answer as `ValType( xValue ) == "D"`.
 *
 * Only the first argument is tested. Further arguments are ignored.
 *
 * $NOTES$
 * IsDate() never raises an error. Without an argument it returns .F.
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
 * Date(), CToD(), SToD(), DToS(), ValType()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL dToday := Date()

   s_Check( 'IsDate( Date() )              ', IsDate( dToday ), .T. )
   s_Check( 'IsDate( CToD( "" ) )          ', IsDate( CToD( "" ) ), .T. )
   s_Check( 'IsDate( SToD( "20260101" ) )  ', IsDate( SToD( "20260101" ) ), .T. )
   s_Check( 'IsDate( dToday + 1 )          ', IsDate( dToday + 1 ), .T. )
   s_Check( 'IsDate( DToS( dToday ) )      ', IsDate( DToS( dToday ) ), .F. )
   s_Check( 'IsDate( "2026-01-01" )        ', IsDate( "2026-01-01" ), .F. )
   s_Check( 'IsDate( 20260101 )            ', IsDate( 20260101 ), .F. )
   s_Check( 'IsDate( NIL )                 ', IsDate( NIL ), .F. )
   s_Check( 'IsDate()                      ', IsDate(), .F. )
   s_Check( 'IsDate( 1, dToday )           ', IsDate( 1, dToday ), .F. )
   s_Check( 'IsDate(): no error            ', s_ErrorCode( {|| IsDate() } ), 0 )
   s_Check( 'Same as ValType() == "D"      ', IsDate( dToday ), ValType( dToday ) == "D" )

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

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
