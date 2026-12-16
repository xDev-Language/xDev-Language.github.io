/*
 * $DOC$
 * $NAME$
 * Month()
 *
 * $ONELINER$
 * Convert a date value to the number of the month
 *
 * $SYNTAX$
 * Month( dDate ) --> nMonth
 *
 * $ARGUMENTS$
 * `dDate`: the date to examine.
 *
 * $RETURNS$
 * The month, from 1 for January to 12 for December. Zero for an empty
 * date.
 *
 * $DESCRIPTION$
 * Month() takes the month part of a date. It does not depend on SET DATE,
 * SET CENTURY or SET EPOCH. Day() and Year() return the other parts.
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
 * Day(), Year(), DoW(), Date()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL dDay := Date( 2026, 12, 15 )

   s_Check( 'Month( dDay )                     ', Month( dDay ), 12 )
   s_Check( 'Month( dDay + 20 )                ', Month( dDay + 20 ), 1 )
   s_Check( 'Month( Date( 2026, 2, 30 ) )      ', Month( Date( 2026, 2, 30 ) ), 3 )
   s_Check( 'Month( SToD( "20260704" ) )       ', Month( SToD( "20260704" ) ), 7 )
   s_Check( 'Month( SToD( "" ) )               ', Month( SToD( "" ) ), 0 )
   s_Check( 'Month( 12 ): expected error       ', s_Fails( {|| Month( 12 ) } ), .T. )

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
