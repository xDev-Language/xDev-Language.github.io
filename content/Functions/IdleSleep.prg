/*
 * $DOC$
 * $NAME$
 * IdleSleep()
 *
 * $ONELINER$
 * Wait a number of seconds without doing any work
 *
 * $SYNTAX$
 * IdleSleep( nSeconds ) --> NIL
 *
 * $ARGUMENTS$
 * `nSeconds`: how long to wait. It can have a fraction: 0.25 is a quarter
 * of a second.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * IdleSleep() stops the thread that calls it for `nSeconds` seconds and
 * gives the processor to other programs. 0 or a negative number returns at
 * once.
 *
 * IdleSleep() does nothing else while it waits. It does not read the
 * keyboard or the mouse, it does not process the events of the screen
 * driver and it runs no code of the program. Keys pressed during the wait
 * are read later, for example by Inkey().
 *
 * On Windows the time is counted in whole milliseconds, a smaller part is
 * dropped. On Linux the wait can be shorter when a signal arrives.
 *
 * IdleSleep() waits the same way as SecondsSleep().
 *
 * $NOTES$
 * `nSeconds` that is missing or not a number raises error 1102.
 *
 * `Inkey( nSeconds )` waits too, but ends when a key is pressed.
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
 * SecondsSleep(), MilliSec(), Inkey(), Seconds()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nStart
   LOCAL xResult

   // 0 and a negative number return at once
   nStart := Seconds()
   xResult := IdleSleep( 0 )
   IdleSleep( -1 )
   s_Check( 'IdleSleep( 0 ) gives NIL          ', xResult, NIL )
   s_Check( '0 and -1 do not wait              ', Seconds() - nStart < 0.1, .T. )

   // The whole example waits at most 0.2 seconds
   nStart := Seconds()
   IdleSleep( 0.2 )
   s_Check( 'IdleSleep( 0.2 ) waits            ', Seconds() - nStart >= 0.15, .T. )

   s_Check( 'IdleSleep( "1" ): error 1102      ', s_ErrorCode( {|| IdleSleep( "1" ) } ), 1102 )
   s_Check( 'IdleSleep(): error 1102           ', s_ErrorCode( {|| IdleSleep() } ), 1102 )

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
