/*
 * $DOC$
 * $NAME$
 * CToD()
 *
 * $ONELINER$
 * Convert a date string to a date value
 *
 * $SYNTAX$
 * CToD( cDate, [cFormat] ) --> dDate
 *
 * $ARGUMENTS$
 * `cDate`: the text of the date, such as "12/15/26".
 * `cFormat`: the date format of `cDate`, such as "dd.mm.yyyy". Without it
 * CToD() uses the format of SET DATE.
 *
 * $RETURNS$
 * A value of type DATE. An empty date when `cDate` is not a valid date in
 * the format.
 *
 * $DESCRIPTION$
 * CToD() reads `cDate` along the format. The letters Y, M and D of the
 * format stand for the digits of the year, the month and the day, in
 * uppercase or lowercase. Each letter takes exactly one digit from `cDate`,
 * so "mm" needs two digits: "02" is valid, "2" is not. Any other character
 * of the format skips one character of `cDate`, and the characters skipped
 * are not compared. So "2026/12/15" reads the same as "2026-12-15" in the
 * format "yyyy-mm-dd". Text after the end of the format is ignored.
 *
 * A year of one or two digits gets its century from SET EPOCH: the year
 * falls in the 100 years that start at the SET EPOCH year. With the
 * default SET EPOCH of 1900, "26" is 1926. With SET EPOCH TO 1950, "26" is
 * 2026 and "75" is 1975.
 *
 * The result is an empty date when a digit is missing, when the month is
 * not from 1 to 12, when the day does not exist in its month, such as 30
 * February, or when the year is 0. An empty `cDate` also gives an empty
 * date.
 *
 * $NOTES$
 * The default SET DATE format is "MM/DD/YY". SET CENTURY changes the
 * number of Y letters in it. A program that reads dates from text should
 * set the format it expects, or pass `cFormat`. To make a date from
 * numbers use Date( nYear, nMonth, nDay ), and from text in the form
 * YYYYMMDD use SToD(). Neither depends on SET DATE.
 *
 * `cDate` that is missing or not a string raises an argument error. So
 * does `cFormat` when it is passed and is not a string, NIL included.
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
 * DToC(), SToD(), DToS(), Date()
 *
 * $DOCEND$
 */

#include "set.ch"

PROCEDURE Main()

   LOCAL cFormat := Set( _SET_DATEFORMAT, "yyyy-mm-dd" )
   LOCAL nEpoch := Set( _SET_EPOCH, 1950 )

   s_Check( 'DToS( CToD( "2026-12-15" ) )             ', DToS( CToD( "2026-12-15" ) ), "20261215" )
   s_Check( 'DToS( CToD( "2026/12/15" ) )             ', DToS( CToD( "2026/12/15" ) ), "20261215" )
   s_Check( 'DToS( CToD( "2024-02-29" ) )             ', DToS( CToD( "2024-02-29" ) ), "20240229" )
   s_Check( 'DToS( CToD( "2026-02-30" ) )             ', DToS( CToD( "2026-02-30" ) ), "        " )
   s_Check( 'DToS( CToD( "2026-2-5" ) )               ', DToS( CToD( "2026-2-5" ) ), "        " )
   s_Check( 'DToS( CToD( "" ) )                       ', DToS( CToD( "" ) ), "        " )
   s_Check( 'DToS( CToD( "15.12.26", "dd.mm.yy" ) )   ', DToS( CToD( "15.12.26", "dd.mm.yy" ) ), "20261215" )
   s_Check( 'DToS( CToD( "15.12.75", "dd.mm.yy" ) )   ', DToS( CToD( "15.12.75", "dd.mm.yy" ) ), "19751215" )
   s_Check( 'Same as Date( 2026, 12, 15 )             ',CToD( "2026-12-15" ) == Date( 2026, 12, 15 ), .T. )
   s_Check( 'CToD( 20261215 ): expected error         ', s_Fails( {|| CToD( 20261215 ) } ), .T. )
   s_Check( 'CToD( "2026-12-15", 1 ): expected error  ', s_Fails( {|| CToD( "2026-12-15", 1 ) } ), .T. )

   Set( _SET_EPOCH, nEpoch )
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
