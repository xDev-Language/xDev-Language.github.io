/*
 * $DOC$
 * $NAME$
 * MState()
 *
 * $ONELINER$
 * Get the state of the mouse in one array
 *
 * $SYNTAX$
 * MState() --> aState
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * A new array of `LLM_STATE_LEN` (11) elements. The constants are in
 * llibg.ch:
 *
 * | Constant                  | Contents                                          |
 * |---------------------------|---------------------------------------------------|
 * | `LLM_STATE_X` (1)         | the column times the width of a cell, in pixels   |
 * | `LLM_STATE_Y` (2)         | the row times the height of a cell, in pixels     |
 * | `LLM_STATE_ROW` (3)       | the row of the mouse                              |
 * | `LLM_STATE_COL` (4)       | the column of the mouse                           |
 * | `LLM_STATE_LEFT` (5)      | `LLM_BUTTON_DOWN` (1) or `LLM_BUTTON_UP` (0)      |
 * | `LLM_STATE_RIGHT` (6)     | `LLM_BUTTON_DOWN` (1) or `LLM_BUTTON_UP` (0)      |
 * | `LLM_STATE_VISIBLE` (7)   | `.T.` when the pointer is shown                   |
 * | `LLM_STATE_DRIVER` (8)    | always 0                                          |
 * | `LLM_STATE_SHAPE` (9)     | always `LLM_CURSOR_ARROW` (-1)                    |
 * | `LLM_STATE_CLICKS_LEFT` (10)  | the presses of the left button since the last MState()  |
 * | `LLM_STATE_CLICKS_RIGHT` (11) | the presses of the right button since the last MState() |
 *
 * When MPresent() returns `.F.` all the numbers are 0 and
 * `LLM_STATE_VISIBLE` is `.F.`.
 *
 * $DESCRIPTION$
 * MState() first reads one waiting event from the driver into the
 * keyboard buffer, then takes the state of the mouse:
 *
 * - The row and the column are the ones MRow() and MCol() give, held in
 *   the region of MSetBounds().
 * - `LLM_STATE_X` and `LLM_STATE_Y` are worked out from the cell, not read
 *   from the pointer. A cell is GtGetFontWidth() by GtGetFontSize()
 *   pixels, 8 by 16 when the driver gives no size. GtGetMouseXY() gives
 *   the exact pixel.
 * - The buttons are the ones MLeftDown() and MRightDown() report.
 * - `LLM_STATE_VISIBLE` is the visibility set with MShow(), MHide(),
 *   MSetCursor() or MRestState(), the same in every driver.
 * - The presses count the presses and the double clicks of each button
 *   that the driver put into the keyboard buffer. Each call of MState()
 *   starts counting anew from 0, so a second call right after the first
 *   gives 0 unless a button was pressed in between.
 *
 * $NOTES$
 * Without a mouse MState() returns the zeros at once. It reads no event
 * then and does not start counting the presses anew.
 *
 * In GTWVT, GTXWC, GTSDL3 and GTGLFW the mouse is present while
 * GtIsMouse() is `.T.`. In GTANSI it is present when the terminal or the
 * console reports the mouse.
 *
 * An argument given to MState() is ignored.
 *
 * MState() needs a screen driver. Without one it raises error 1901.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * llibg.ch
 *
 * $SEEALSO$
 * MSaveState(), MRestState(), MRow(), MCol(), MLeftDown(), MRightDown(), GtGetMouseXY(), GtIsMouse(), GtSetMouse(), NumButtons(), GtGetFontWidth(), GtGetFontSize()
 *
 * $DOCEND$
 */

#include "llibg.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aSave := MSaveState()
   LOCAL lMouse := GtIsMouse()
   LOCAL lPresent := MPresent()
   LOCAL aState := MState()
   LOCAL nWidth := IIF( GtGetFontWidth() > 0, GtGetFontWidth(), 8 )
   LOCAL nHeight := IIF( GtGetFontSize() > 0, GtGetFontSize(), 16 )

   s_Check( 'MState() is an array            ', ValType( aState ), "A" )
   s_Check( 'LLM_STATE_LEN elements          ', Len( aState ), LLM_STATE_LEN )
   s_Check( 'Row is a number                 ', ValType( aState[ LLM_STATE_ROW ] ), "N" )
   s_Check( 'Column is a number              ', ValType( aState[ LLM_STATE_COL ] ), "N" )
   s_Check( 'Visibility is logical           ', ValType( aState[ LLM_STATE_VISIBLE ] ), "L" )
   s_Check( 'Driver is 0                     ', aState[ LLM_STATE_DRIVER ], 0 )
   s_Check( 'Shape: arrow, 0 without a mouse ', aState[ LLM_STATE_SHAPE ], IIF( lPresent, LLM_CURSOR_ARROW, 0 ) )
   s_Check( 'X from the column               ', aState[ LLM_STATE_X ], aState[ LLM_STATE_COL ] * nWidth )
   s_Check( 'Y from the row                  ', aState[ LLM_STATE_Y ], aState[ LLM_STATE_ROW ] * nHeight )
   s_Check( 'Left button up or down          ', AScan( { LLM_BUTTON_UP, LLM_BUTTON_DOWN }, aState[ LLM_STATE_LEFT ] ) > 0, .T. )
   s_Check( 'Right button up or down         ', AScan( { LLM_BUTTON_UP, LLM_BUTTON_DOWN }, aState[ LLM_STATE_RIGHT ] ) > 0, .T. )
   s_Check( 'Left presses counted            ', aState[ LLM_STATE_CLICKS_LEFT ] >= 0, .T. )
   s_Check( 'Right presses counted           ', aState[ LLM_STATE_CLICKS_RIGHT ] >= 0, .T. )
   s_Check( 'Counting starts anew            ', MState()[ LLM_STATE_CLICKS_LEFT ], 0 )

   MHide()
   s_Check( 'Hidden pointer                  ', MState()[ LLM_STATE_VISIBLE ], .F. )
   MShow()
   s_Check( 'Shown pointer, .F. no mouse     ', MState()[ LLM_STATE_VISIBLE ], MPresent() )

   MSetBounds( 2, 3, MaxRow() - 1, MaxCol() - 1 )
   aState := MState()
   s_Check( 'Row held in the region          ', IIF( MPresent(), aState[ LLM_STATE_ROW ] >= 2, .T. ), .T. )
   s_Check( 'Column held in the region       ', IIF( MPresent(), aState[ LLM_STATE_COL ] >= 3, .T. ), .T. )

   GtSetMouse( .F. )
   aState := MState()
   s_Check( 'No mouse: zeros and .F.         ', IIF( MPresent(), .T., s_AllZero( aState ) ), .T. )
   GtSetMouse( lMouse )

   s_Check( 'An argument is ignored          ', Len( MState( "x" ) ), LLM_STATE_LEN )

   MRestState( aSave )
   s_Check( 'Visibility restored             ', MSaveState()[ 3 ], aSave[ 3 ] )
   s_Check( 'Mouse restored                  ', GtIsMouse(), lMouse )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

/* .T. when every number is 0 and LLM_STATE_VISIBLE is .F. */
STATIC FUNCTION s_AllZero( aState )

   LOCAL lZero := .T.
   LOCAL nIndex

   FOR nIndex := 1 TO LLM_STATE_LEN
      IF nIndex == LLM_STATE_VISIBLE
         lZero := lZero .AND. ! aState[ nIndex ]
      ELSE
         lZero := lZero .AND. aState[ nIndex ] == 0
      ENDIF
   NEXT

RETURN lZero
