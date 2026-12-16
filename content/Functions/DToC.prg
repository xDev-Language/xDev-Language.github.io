/*
 * $DOC$
 * $NAME$
 * DToC()
 *
 * $ONELINER$
 * Convert a date value to a character string
 *
 * $SYNTAX$
 * DToC( dDate ) --> cDate
 *
 * $ARGUMENTS$
 * `dDate`: the date to convert.
 *
 * $RETURNS$
 * The date as text in the SET DATE format.
 *
 * $DESCRIPTION$
 * DToC() writes the date along the SET DATE format. "YYYY" gives the year
 * in four digits and "YY" its last two digits. "MM" and "DD" give the month
 * and the day in two digits each. The letters can be uppercase or
 * lowercase. Other characters of the format, such as "/", "." or "-", are
 * copied as they are.
 *
 * For an empty date the digits become spaces and the other characters
 * stay, so the format "mm/dd/yy" gives "  /  /  ".
 *
 * $NOTES$
 * The default SET DATE format is "MM/DD/YY". SET CENTURY changes the
 * number of Y letters in it. SET EPOCH has no effect on DToC().
 *
 * The result depends on these settings, so do not use it in index keys or
 * to compare dates. DToS() gives a text that is always the same.
 *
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
 * CToD(), DToS(), SToD(), Date()
 *
 * $DOCEND$
 */

#include "set.ch"

PROCEDURE Main()

   LOCAL dDay := Date( 2026, 12, 15 )
   LOCAL cFormat := Set( _SET_DATEFORMAT, "yyyy-mm-dd" )

   s_Check( 'yyyy-mm-dd: DToC( dDay )          ', DToC( dDay ), "2026-12-15" )
   s_Check( 'yyyy-mm-dd: DToC( dDay + 20 )     ', DToC( dDay + 20 ), "2027-01-04" )
   s_Check( 'yyyy-mm-dd: DToC( SToD( "" ) )    ', DToC( SToD( "" ) ), "    -  -  " )
   s_Check( 'yyyy-mm-dd: CToD( DToC( dDay ) )  ', CToD( DToC( dDay ) ) == dDay, .T. )

   Set( _SET_DATEFORMAT, "dd/mm/yy" )
   s_Check( 'dd/mm/yy:   DToC( dDay )          ', DToC( dDay ), "15/12/26" )
   s_Check( 'dd/mm/yy:   DToC( SToD( "" ) )    ', DToC( SToD( "" ) ), "  /  /  " )

   Set( _SET_DATEFORMAT, "dd.mm.yyyy" )
   s_Check( 'dd.mm.yyyy: DToC( dDay )          ', DToC( dDay ), "15.12.2026" )
   s_Check( 'DToC( "2026" ): expected error    ', s_Fails( {|| DToC( "2026" ) } ), .T. )

   Set( _SET_DATEFORMAT, cFormat )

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
