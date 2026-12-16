/*
 * $DOC$
 * $NAME$
 * TToC()
 *
 * $ONELINER$
 * Convert a time in milliseconds to a local date and time string
 *
 * $SYNTAX$
 * TToC( nTimeMs ) --> cDateTime
 *
 * $ARGUMENTS$
 * `nTimeMs`: a moment as the number of milliseconds since
 * 1970-01-01 00:00:00 UTC, as FileTimeGet() gives it.
 *
 * $RETURNS$
 * The local date and time of the moment as "date hh:mm:ss". An empty
 * string when the system cannot convert the moment to local time.
 *
 * $DESCRIPTION$
 * xDev has no timestamp type. A moment in time is a number of
 * milliseconds since 1970-01-01 00:00:00 UTC, the number that
 * FileTimeGet() returns and FileTimeSet() takes. TToC() turns that number
 * into text.
 *
 * The moment is converted to the local time zone of the computer. The
 * date part is written as DToC() writes it, in the SET DATE format, so SET
 * DATE and SET CENTURY change it. A space follows, then the time in
 * 24-hour form "hh:mm:ss". With SET DATE "yyyy-mm-dd" the result looks
 * like "2026-07-01 14:00:00", 19 characters.
 *
 * The milliseconds are not shown, the time is cut down to its second. The
 * fraction of `nTimeMs` is dropped. A moment before 1970 is rounded down
 * to its second as well.
 *
 * $NOTES$
 * The result depends on the time zone of the computer and on its daylight
 * saving rules. The same `nTimeMs` gives different text on computers in
 * different zones.
 *
 * MilliSeconds() counts its milliseconds from another starting point, so
 * its value is not a valid `nTimeMs`.
 *
 * When the system cannot convert the moment, the result is "". On Windows
 * this is the case for a moment before 1970.
 *
 * `nTimeMs` that is missing or not a number raises an argument error, code
 * 1102. A date is not accepted.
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
 * FileTimeGet(), FileTimeSet(), DToC(), Time(), AmPm(), SetCentury()
 *
 * $DOCEND$
 */

#include "set.ch"

PROCEDURE Main()

   // 2026-07-01 12:00:00 UTC in milliseconds since 1970-01-01 00:00:00 UTC
   LOCAL nNoon := 1782907200000
   LOCAL nDay := 86400000
   LOCAL cFormat := Set( _SET_DATEFORMAT, "yyyy-mm-dd" )
   LOCAL cText := TToC( nNoon )
   LOCAL cNext := TToC( nNoon + nDay )
   LOCAL dLocal := CToD( Left( cText, 10 ) )

   // The local date depends on the time zone: 30 June, 1 July or 2 July
   s_Check( 'Len( TToC( nNoon ) ) with yyyy-mm-dd  ', Len( cText ), 19 )
   s_Check( 'Date and time are split by a space    ', SubStr( cText, 11, 1 ), " " )
   s_Check( 'The time has the form hh:mm:ss        ', SubStr( cText, 14, 1 ) + SubStr( cText, 17, 1 ), "::" )
   s_Check( 'The local date is near 1 July 2026    ', dLocal >= SToD( "20260630" ) .AND. dLocal <= SToD( "20260702" ), .T. )
   s_Check( 'The seconds of a whole minute         ', Right( cText, 2 ), "00" )
   s_Check( 'Milliseconds are cut                  ', Right( TToC( nNoon + 45999 ), 2 ), "45" )
   s_Check( 'One day later: the next date          ', CToD( Left( cNext, 10 ) ) == dLocal + 1, .T. )
   s_Check( 'One day later: the same time          ', Right( cNext, 8 ), Right( cText, 8 ) )

   Set( _SET_DATEFORMAT, "dd.mm.yyyy" )
   s_Check( 'The date part is DToC() of the date   ', Left( TToC( nNoon ), 10 ), DToC( dLocal ) )

   Set( _SET_DATEFORMAT, "dd.mm.yy" )
   s_Check( 'Len( TToC( nNoon ) ) with dd.mm.yy    ', Len( TToC( nNoon ) ), 17 )

   s_Check( 'TToC( "0" ): expected error           ', s_ErrorCode( {|| TToC( "0" ) } ), 1102 )
   s_Check( 'TToC( dDate ): expected error         ', s_ErrorCode( {|| TToC( SToD( "20260701" ) ) } ), 1102 )
   s_Check( 'TToC(): expected error                ', s_ErrorCode( {|| TToC() } ), 1102 )

   Set( _SET_DATEFORMAT, cFormat )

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
