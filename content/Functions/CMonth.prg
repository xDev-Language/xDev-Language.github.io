/*
 * $DOC$
 * $NAME$
 * CMonth()
 *
 * $ONELINER$
 * Convert a date to a character month name
 *
 * $SYNTAX$
 * CMonth( dDate ) --> cMonthName
 *
 * $ARGUMENTS$
 * `dDate`: the date to examine.
 *
 * $RETURNS$
 * The English name of the month of the date, from "January" to
 * "December". An empty string for an empty date.
 *
 * $DESCRIPTION$
 * CMonth() gives the name of the month that Month() gives as a number.
 * The name starts with an uppercase letter and the other letters are
 * lowercase, such as "December".
 *
 * The names are always in English. No setting changes the language.
 * CMonth() does not depend on SET DATE, SET CENTURY or SET EPOCH.
 *
 * $NOTES$
 * To name a month from its number, 1 to 12, use NToCMonth().
 *
 * `dDate` that is missing or not a date raises an argument error, code
 * 1102. A number or a string is not accepted either.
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
 * Month(), NToCMonth(), CDoW(), MDY(), DMY(), Date(), SToD()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'CMonth( 15 Jan 2026 )                ', CMonth( SToD( "20260115" ) ), "January" )
   s_Check( 'CMonth( 29 Feb 2024 )                ', CMonth( SToD( "20240229" ) ), "February" )
   s_Check( 'CMonth( 1 May 2026 )                 ', CMonth( SToD( "20260501" ) ), "May" )
   s_Check( 'CMonth( 30 Sep 2026 )                ', CMonth( SToD( "20260930" ) ), "September" )
   s_Check( 'CMonth( 15 Dec 2026 )                ', CMonth( SToD( "20261215" ) ), "December" )
   s_Check( 'CMonth( SToD( "" ) )                 ', CMonth( SToD( "" ) ), "" )
   s_Check( 'Same as NToCMonth( Month( dDate ) )  ', CMonth( SToD( "20261215" ) ), NToCMonth( Month( SToD( "20261215" ) ) ) )
   s_Check( 'CMonth( 12 ): expected error         ', s_ErrorCode( {|| CMonth( 12 ) } ), 1102 )
   s_Check( 'CMonth( "20261215" ): expected error ', s_ErrorCode( {|| CMonth( "20261215" ) } ), 1102 )
   s_Check( 'CMonth(): expected error             ', s_ErrorCode( {|| CMonth() } ), 1102 )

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
