/*
 * $DOC$
 * $NAME$
 * Tone()
 *
 * $ONELINER$
 * Sound a tone of a given frequency and duration
 *
 * $SYNTAX$
 * Tone( nFrequency, [nDuration] ) --> NIL
 *
 * $ARGUMENTS$
 * `nFrequency`: the pitch in hertz, for example 440.
 *
 * `nDuration`: how long the tone lasts, in ticks of the clock. A tick is
 * 1/18.2 of a second, so 18 ticks are about one second. Without it, or
 * with `NIL`, the tone lasts one tick, about 55 milliseconds.
 *
 * $RETURNS$
 * `NIL`.
 *
 * $DESCRIPTION$
 * Tone() stops the program for the whole duration. It returns when the
 * time has passed. The program does not read the keyboard meanwhile.
 *
 * Both numbers lose their fraction first: `Tone( 440.7, 2.9 )` is
 * `Tone( 440, 2 )`, and a duration below 1 is 0.
 *
 * - On Windows a frequency from 37 to 32767 Hz sounds through the system.
 *   Any other frequency sounds nothing, but the program still waits for
 *   the duration.
 * - On Linux Tone() sounds nothing. It only waits for the duration.
 *
 * A duration of 0 or less returns at once.
 *
 * Tone() does not use the screen driver. It works the same in GTWVT,
 * GTXWC, GTSDL3, GTGLFW and GTANSI, and also without a screen driver.
 *
 * $NOTES$
 * A frequency of 0 makes a quiet pause of the given number of ticks.
 *
 * `nFrequency` that is missing or not a number raises argument error
 * 1102. `nDuration` that is not a number and not `NIL` raises argument
 * error 1102 as well. Nothing sounds then.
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
 * GtPlaySound(), MilliSec(), Inkey()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nStart

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| Tone() } ), 1102 )
   s_Check( 'String: error 1102              ', s_ErrorCode( {|| Tone( "440" ) } ), 1102 )
   s_Check( 'String duration: error 1102     ', s_ErrorCode( {|| Tone( 440, "2" ) } ), 1102 )

   // frequency 0 sounds nothing, the 2 ticks still pass: about 0.11 seconds
   nStart := Seconds()
   s_Check( 'Tone( 0, 2 ) returns NIL        ', Tone( 0, 2 ), NIL )
   s_Check( 'Tone( 0, 2 ) waited             ', Seconds() - nStart >= 0.09, .T. )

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
