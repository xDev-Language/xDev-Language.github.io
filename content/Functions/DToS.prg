/*
 * $DOC$
 * $NAME$
 * DToS()
 *
 * $ONELINER$
 * Convert a date to a string in the form YYYYMMDD
 *
 * $SYNTAX$
 * DToS( dDate ) --> cDate
 *
 * $ARGUMENTS$
 * `dDate`: the date to convert.
 *
 * $RETURNS$
 * Eight characters: the year in four digits, the month and the day in two
 * digits each. Eight spaces for an empty date.
 *
 * $DESCRIPTION$
 * DToS() writes a date always in the same form, whatever SET DATE, SET
 * CENTURY and SET EPOCH say. Such texts sort in the order of the dates, so
 * DToS() is used in index keys and file names. SToD() does the reverse.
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
 * SToD(), Date()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'DToS( Date( 2026, 12, 15 ) )      ', DToS( Date( 2026, 12, 15 ) ), "20261215" )
   s_Check( 'DToS( Date( 2027, 1, 4 ) )        ', DToS( Date( 2027, 1, 4 ) ), "20270104" )
   s_Check( 'DToS( SToD( "20240229" ) )        ', DToS( SToD( "20240229" ) ), "20240229" )
   s_Check( 'DToS( SToD( "" ) )                ', DToS( SToD( "" ) ), "        " )
   s_Check( 'Len( DToS( Date() ) )             ', Len( DToS( Date() ) ), 8 )
   s_Check( 'Sort order                        ', DToS( Date( 2026, 9, 1 ) ) < DToS( Date( 2026, 10, 1 ) ), .T. )
   s_Check( 'DToS( "2026" ): expected error    ', s_Fails( {|| DToS( "2026" ) } ), .T. )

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
