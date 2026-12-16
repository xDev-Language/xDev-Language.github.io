/*
 * $DOC$
 * $NAME$
 * CDoW()
 *
 * $ONELINER$
 * Convert a date value to a character day of the week
 *
 * $SYNTAX$
 * CDoW( dDate ) --> cDayName
 *
 * $ARGUMENTS$
 * `dDate`: the date to examine.
 *
 * $RETURNS$
 * The English name of the day of the week, from "Sunday" to "Saturday".
 * An empty string for an empty date.
 *
 * $DESCRIPTION$
 * CDoW() gives the name of the day that DoW() gives as a number. The
 * name starts with an uppercase letter and the other letters are
 * lowercase, such as "Tuesday".
 *
 * The names are always in English. No setting changes the language. CDoW()
 * does not depend on SET DATE, SET CENTURY or SET EPOCH.
 *
 * $NOTES$
 * To name a day from its number, 1 for Sunday to 7 for Saturday, use
 * NToCDoW().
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
 * DoW(), NToCDoW(), CMonth(), Day(), Date(), SToD()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'CDoW( 13 Dec 2026 )                ', CDoW( SToD( "20261213" ) ), "Sunday" )
   s_Check( 'CDoW( 14 Dec 2026 )                ', CDoW( SToD( "20261214" ) ), "Monday" )
   s_Check( 'CDoW( 15 Dec 2026 )                ', CDoW( SToD( "20261215" ) ), "Tuesday" )
   s_Check( 'CDoW( 16 Dec 2026 )                ', CDoW( SToD( "20261216" ) ), "Wednesday" )
   s_Check( 'CDoW( 17 Dec 2026 )                ', CDoW( SToD( "20261217" ) ), "Thursday" )
   s_Check( 'CDoW( 18 Dec 2026 )                ', CDoW( SToD( "20261218" ) ), "Friday" )
   s_Check( 'CDoW( 19 Dec 2026 )                ', CDoW( SToD( "20261219" ) ), "Saturday" )
   s_Check( 'CDoW( 1 Jan 2000 )                 ', CDoW( SToD( "20000101" ) ), "Saturday" )
   s_Check( 'CDoW( 29 Feb 2024 )                ', CDoW( SToD( "20240229" ) ), "Thursday" )
   s_Check( 'CDoW( SToD( "" ) )                 ', CDoW( SToD( "" ) ), "" )
   s_Check( 'Same as NToCDoW( DoW( dDate ) )    ', CDoW( SToD( "20261215" ) ), NToCDoW( DoW( SToD( "20261215" ) ) ) )
   s_Check( 'CDoW( 3 ): expected error          ', s_ErrorCode( {|| CDoW( 3 ) } ), 1102 )
   s_Check( 'CDoW( "20261215" ): expected error ', s_ErrorCode( {|| CDoW( "20261215" ) } ), 1102 )
   s_Check( 'CDoW(): expected error             ', s_ErrorCode( {|| CDoW() } ), 1102 )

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
