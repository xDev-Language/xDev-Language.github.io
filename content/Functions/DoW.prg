/*
 * $DOC$
 * $NAME$
 * DoW()
 *
 * $ONELINER$
 * Convert a date value to a numeric day of the week
 *
 * $SYNTAX$
 * DoW( dDate ) --> nDay
 *
 * $ARGUMENTS$
 * `dDate`: the date to examine.
 *
 * $RETURNS$
 * The day of the week, from 1 for Sunday to 7 for Saturday. Zero for an
 * empty date.
 *
 * $DESCRIPTION$
 * DoW() counts the week from Sunday: 1 is Sunday, 2 is Monday and so on
 * up to 7 for Saturday. It does not depend on SET DATE, SET CENTURY or SET
 * EPOCH.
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
 * Day(), Month(), Year(), Date()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'DoW( Date( 2026, 12, 13 ) ) Sunday   ', DoW( Date( 2026, 12, 13 ) ), 1 )
   s_Check( 'DoW( Date( 2026, 12, 14 ) ) Monday   ', DoW( Date( 2026, 12, 14 ) ), 2 )
   s_Check( 'DoW( Date( 2026, 12, 15 ) ) Tuesday  ', DoW( Date( 2026, 12, 15 ) ), 3 )
   s_Check( 'DoW( Date( 2026, 12, 19 ) ) Saturday ', DoW( Date( 2026, 12, 19 ) ), 7 )
   s_Check( 'DoW( Date( 2000, 1, 1 ) ) Saturday   ', DoW( Date( 2000, 1, 1 ) ), 7 )
   s_Check( 'DoW( SToD( "" ) )                    ', DoW( SToD( "" ) ), 0 )
   s_Check( 'DoW( "Sunday" ): expected error      ', s_Fails( {|| DoW( "Sunday" ) } ), .T. )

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
