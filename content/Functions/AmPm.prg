/*
 * $DOC$
 * $NAME$
 * AmPm()
 *
 * $ONELINER$
 * Convert a 24-hour time string to 12-hour form with an am or pm suffix
 *
 * $SYNTAX$
 * AmPm( cTime ) --> cAmPmTime
 *
 * $ARGUMENTS$
 * `cTime`: a time of day in 24-hour form that starts with the hour, such
 * as "13:45:10" from Time().
 *
 * $RETURNS$
 * The time in 12-hour form followed by " am" or " pm".
 *
 * $DESCRIPTION$
 * AmPm() reads the hour from the digits at the start of `cTime`. The rest
 * of the text is kept as it is, so "hh:mm", "hh:mm:ss" and
 * "hh:mm:ss:cc" all work.
 *
 * | Hour | Result | Example |
 * |---|---|---|
 * | 0 or 24 | the first two characters become "12", " am" is added | "00:30:00" gives "12:30:00 am" |
 * | 1 to 11 | the text stays, " am" is added | "09:30" gives "09:30 am" |
 * | 12 | the text stays, " pm" is added | "12:00" gives "12:00 pm" |
 * | 13 to 23 | the first two characters become the hour minus 12, " pm" is added | "23:59:59" gives "11:59:59 pm" |
 *
 * For the hours 13 to 21 the new hour has one digit and gets a leading
 * space in place of the zero, so "13:45:10" gives " 1:45:10 pm". The hours
 * 1 to 11 keep the text as it was, leading zero included. For a text of
 * two characters or more the result is always three characters longer
 * than `cTime`, so a column of AmPm( Time() ) values stays aligned.
 *
 * $NOTES$
 * AmPm() does not check the time. A text that does not start with digits
 * counts as hour 0, so "" gives "12 am". The hour is taken from the
 * leading digits, so "9:30" gives "9:30 am", but for an hour of 13 or more
 * the first two characters are replaced, so use two digits for the hour.
 * An hour above 24 gives a wrong result.
 *
 * `cTime` that is missing or not a string raises an argument error, code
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
 * Time(), Seconds(), SecToTime(), TimeToSec(), TString()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'AmPm( "00:00:00" )            ', AmPm( "00:00:00" ), "12:00:00 am" )
   s_Check( 'AmPm( "00:30:00" )            ', AmPm( "00:30:00" ), "12:30:00 am" )
   s_Check( 'AmPm( "09:30" )               ', AmPm( "09:30" ), "09:30 am" )
   s_Check( 'AmPm( "11:59:59" )            ', AmPm( "11:59:59" ), "11:59:59 am" )
   s_Check( 'AmPm( "12:00" )               ', AmPm( "12:00" ), "12:00 pm" )
   s_Check( 'AmPm( "13:45:10" )            ', AmPm( "13:45:10" ), " 1:45:10 pm" )
   s_Check( 'AmPm( "22:15" )               ', AmPm( "22:15" ), "10:15 pm" )
   s_Check( 'AmPm( "23:59:59" )            ', AmPm( "23:59:59" ), "11:59:59 pm" )
   s_Check( 'AmPm( "24:00:00" )            ', AmPm( "24:00:00" ), "12:00:00 am" )
   s_Check( 'AmPm( "18:05:30:25" )         ', AmPm( "18:05:30:25" ), " 6:05:30:25 pm" )
   s_Check( 'AmPm( "9:30" )                ', AmPm( "9:30" ), "9:30 am" )
   s_Check( 'Len( AmPm( Time() ) )         ', Len( AmPm( Time() ) ), 11 )
   s_Check( 'AmPm( 1345 ): expected error  ', s_ErrorCode( {|| AmPm( 1345 ) } ), 1102 )
   s_Check( 'AmPm(): expected error        ', s_ErrorCode( {|| AmPm() } ), 1102 )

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
