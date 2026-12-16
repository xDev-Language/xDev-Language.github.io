/*
 * $DOC$
 * $NAME$
 * Year()
 *
 * $ONELINER$
 * Convert a date value to the year as a numeric value
 *
 * $SYNTAX$
 * Year( dDate ) --> nYear
 *
 * $ARGUMENTS$
 * `dDate`: the date to examine.
 *
 * $RETURNS$
 * The year with all its digits, such as 2026. Zero for an empty date.
 *
 * $DESCRIPTION$
 * Year() takes the year part of a date. It always returns the full year.
 * It does not depend on SET DATE, SET CENTURY or SET EPOCH. Day() and
 * Month() return the other parts.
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
 * Day(), Month(), DoW(), Date()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL dDay := Date( 2026, 12, 15 )

   s_Check( 'Year( dDay )                      ', Year( dDay ), 2026 )
   s_Check( 'Year( dDay + 20 )                 ', Year( dDay + 20 ), 2027 )
   s_Check( 'Year( Date( 1999, 12, 31 ) )      ', Year( Date( 1999, 12, 31 ) ), 1999 )
   s_Check( 'Year( Date( 2026, 13, 1 ) )       ', Year( Date( 2026, 13, 1 ) ), 2027 )
   s_Check( 'Year( SToD( "" ) )                ', Year( SToD( "" ) ), 0 )
   s_Check( 'Year( 2026 ): expected error      ', s_Fails( {|| Year( 2026 ) } ), .T. )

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
