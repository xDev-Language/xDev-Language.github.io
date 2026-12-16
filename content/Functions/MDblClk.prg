/*
 * $DOC$
 * $NAME$
 * MDblClk()
 *
 * $ONELINER$
 * Get or set the time of a mouse double click in milliseconds
 *
 * $SYNTAX$
 * MDblClk( [nNewSpeed] ) --> nSpeed
 *
 * $ARGUMENTS$
 * `nNewSpeed`: the new time in milliseconds between two presses of a
 * button that still make a double click. A number with a fraction is cut
 * to its whole part. Only a value above 0 is set. 0, a negative number or
 * NIL only read the time.
 *
 * $RETURNS$
 * The time from before the call when `nNewSpeed` sets a new time, else the
 * time as it is now.
 *
 * $DESCRIPTION$
 * MDblClk() without an argument returns the time of a double click.
 * MDblClk( nNewSpeed ) sets a new time and returns the old one.
 *
 * The time starts at 500. GTXWC takes the time of the desktop instead when
 * the desktop gives one.
 *
 * The second press of a button within the time is put into the keyboard
 * buffer as `K_LDBLCLK`, `K_RDBLCLK` or `K_MDBLCLK` in place of
 * `K_LBUTTONDOWN`, `K_RBUTTONDOWN` or `K_MBUTTONDOWN`. Inkey() returns
 * these keys under the event masks `INKEY_LDOWN`, `INKEY_RDOWN` and
 * `INKEY_MMIDDLE`. The default mask `INKEY_ALL` holds all three.
 *
 * - GTSDL3 and GTGLFW compare the time of the press with the press before
 *   it. Every further press within the time is again a double click.
 * - GTXWC also asks that the second press is no more than a few pixels
 *   away from the first, 5 or the distance of the desktop. The press after
 *   a double click starts a new one.
 * - GTANSI asks that the second press is on the same cell. The press after
 *   a double click starts a new one. On the console of Windows a double
 *   click that Windows reports is taken as well.
 * - GTWVT keeps the time and returns it, but the double clicks of its
 *   window are decided by Windows, with the time set in Windows.
 *
 * $NOTES$
 * A time of 0 cannot be set with MDblClk(). MDblClk( 0 ) only reads.
 *
 * All windows of WOpen() share one time, the time of the real screen. A
 * time set while a window is selected stays after the window is closed.
 *
 * MDblClk() needs a screen driver. Without one it raises error 1901, also
 * when the argument is wrong. `nNewSpeed` that is not a number and not NIL
 * raises argument error 1102.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * inkey.ch
 *
 * $SEEALSO$
 * MLeftDown(), MRightDown(), NumButtons(), GtSetMouse()
 *
 * $DOCEND$
 */

#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nOld := MDblClk()

   s_Check( 'MDblClk() is a number           ', ValType( nOld ), "N" )
   s_Check( 'MDblClk() is not negative       ', nOld >= 0, .T. )

   s_Check( 'MDblClk( 300 ) gives the old    ', MDblClk( 300 ), nOld )
   s_Check( 'Time 300                        ', MDblClk(), 300 )

   s_Check( 'MDblClk( 250.9 ) gives 300      ', MDblClk( 250.9 ), 300 )
   s_Check( 'Time 250.9 is cut to 250        ', MDblClk(), 250 )

   s_Check( 'MDblClk( 0 ) only reads         ', MDblClk( 0 ), 250 )
   s_Check( 'MDblClk( -100 ) only reads      ', MDblClk( -100 ), 250 )
   s_Check( 'MDblClk( NIL ) only reads       ', MDblClk( NIL ), 250 )
   s_Check( 'Time still 250                  ', MDblClk(), 250 )

   s_Check( 'Text: error 1102                ', s_ErrorCode( {|| MDblClk( "300" ) } ), 1102 )
   s_Check( 'Logical: error 1102             ', s_ErrorCode( {|| MDblClk( .T. ) } ), 1102 )

   s_Check( 'K_LDBLCLK is 1006               ', K_LDBLCLK, 1006 )
   s_Check( 'K_RDBLCLK is 1007               ', K_RDBLCLK, 1007 )
   s_Check( 'K_MDBLCLK is 1010               ', K_MDBLCLK, 1010 )

   // a time of 0 from the desktop cannot be set again, MDblClk( 0 ) only reads
   MDblClk( nOld )
   s_Check( 'Time restored                   ', MDblClk(), IIF( nOld > 0, nOld, 250 ) )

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
