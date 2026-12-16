/*
 * $DOC$
 * $NAME$
 * Day()
 *
 * $ONELINER$
 * Return the day of the month as a numeric value
 *
 * $SYNTAX$
 * Day( dDate ) --> nDay
 *
 * $ARGUMENTS$
 * `dDate`: the date to examine.
 *
 * $RETURNS$
 * The day of the month, from 1 to 31. Zero for an empty date.
 *
 * $DESCRIPTION$
 * Day() takes the day part of a date. It does not depend on SET DATE, SET
 * CENTURY or SET EPOCH. Month() and Year() return the other parts.
 *
 * $NOTES$
 * `dDate` that is missing or not a date raises an argument error.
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
 * Month(), Year(), DoW(), Date()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL dDay := Date( 2026, 12, 15 )

   s_Check( 'Day( dDay )                       ', Day( dDay ), 15 )
   s_Check( 'Day( dDay + 20 )                  ', Day( dDay + 20 ), 4 )
   s_Check( 'Day( Date( 2024, 2, 29 ) )        ', Day( Date( 2024, 2, 29 ) ), 29 )
   s_Check( 'Day( Date( 2026, 2, 30 ) )        ', Day( Date( 2026, 2, 30 ) ), 2 )
   s_Check( 'Day( SToD( "" ) )                 ', Day( SToD( "" ) ), 0 )
   s_Check( 'Day( "15" ): expected error       ', s_Fails( {|| Day( "15" ) } ), .T. )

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
