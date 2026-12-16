/*
 * $DOC$
 * $NAME$
 * Row()
 *
 * $ONELINER$
 * Get the row of the cursor on the screen
 *
 * $SYNTAX$
 * Row() --> nRow
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The row of the cursor, a whole number from 0 to 65535. 0 is the top row
 * of the screen, or of the selected window.
 *
 * $DESCRIPTION$
 * Row() gives the row of the cursor in cells, the same units as MaxRow()
 * and MRow(). Col() gives the column. The cursor is the cell where the
 * next output of DispOut(), DevOut(), `@ ... SAY`, QOut() and QQOut()
 * starts.
 *
 * How the commands and functions move the row:
 *
 * - SetPos( nRow, nCol ) and DevPos( nRow, nCol ) put the cursor on
 *   `nRow`. The command `@ nRow, nCol` clears the row from `nCol` to the
 *   right edge and then calls SetPos(). `@ nRow, nCol SAY` calls DevPos()
 *   and DevOut().
 * - DispOut(), DevOut() and `@ ... SAY` write in the row of the cursor
 *   and do not change the row. Text that goes past the right edge is not
 *   shown and does not go on in the next row.
 * - DispOutAt() writes in its own row and leaves the cursor there while
 *   DispOutAtSetPos() is on, which is the default.
 * - QOut() first goes to column 0 of the next row, then writes its
 *   values. QQOut() writes from the cursor. Both go on in the next row
 *   as soon as a character is written in the last column, and the
 *   characters CR, LF, backspace and tab move the cursor as on a console.
 *   When the next row would be below the last row, the screen scrolls up
 *   by one row and the cursor stays in the last row, MaxRow(). Text that
 *   ends exactly in the last column of the last row therefore scrolls the
 *   screen as well.
 *
 * Row() gives the row as it was set, also when it lies below the screen
 * and is larger than MaxRow(). Such a cursor is not shown. Row() is never
 * negative, SetPos() makes a negative row 0. QOut() and QQOut() first
 * move a cursor outside the screen to the nearest cell of the screen.
 * DispOut() writes nothing in a row outside the screen.
 *
 * Windows of WOpen(): when a window is selected, Row() counts from the
 * top row of the formatted area of that window (see WFormat()), as the
 * output does. Every window keeps a cursor of its own. A new window starts
 * with the cursor in row 0 and column 0. WSelect() makes the cursor of
 * the selected window current again, and window 0 keeps the cursor of the
 * screen. In a window QOut() and QQOut() go on in the next row at the
 * right edge of the window and scroll the window. When WFormat() makes the
 * formatted area smaller, a cursor below the new area goes to its last
 * row. WBox() puts the cursor in row 0 of the area inside the frame.
 *
 * With SET DEVICE TO PRINTER, DevPos() and `@ ... SAY` move the printhead
 * and Row() does not change, see PRow().
 *
 * $NOTES$
 * Row() only reads the row. An argument given to it is ignored and raises
 * no error.
 *
 * Row() needs a screen driver. Without one it raises error 1901.
 *
 * The example keeps the rows in variables first, because the output of
 * the checks moves the cursor too. Then it clears the screen and shows the
 * checks.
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
 * Col(), SetPos(), MaxRow(), DevPos(), DispOut(), DispOutAt(), DispOutAtSetPos(), QOut(), QQOut(), MRow(), WOpen(), WSelect(), WFormat()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nWindow
   LOCAL nSet, nDispOut, nEdge, nWrap, nQOut, nSay, nBelow, nAbove, nScroll
   LOCAL nNew, nInside, nScreen, nClosed

   Scroll()

   SetPos( 3, 10 )
   nSet := Row()

   DispOut( "abc" )
   nDispOut := Row()

   /* DispOut() stops at the right edge and stays in the row */
   SetPos( 4, MaxCol() - 2 )
   DispOut( "abcdef" )
   nEdge := Row()

   /* QQOut() goes on in the next row */
   SetPos( 5, MaxCol() - 2 )
   QQOut( "abcdef" )
   nWrap := Row()

   /* QOut() starts a new row first */
   QOut( "x" )
   nQOut := Row()

   DevPos( 8, 20 )
   DevOut( "Hello" )
   nSay := Row()

   /* a row below the screen is kept, a negative row becomes 0 */
   SetPos( MaxRow() + 5, 0 )
   nBelow := Row()
   SetPos( -2, 0 )
   nAbove := Row()

   /* a character in the last cell scrolls the screen up */
   SetPos( MaxRow(), MaxCol() )
   QQOut( "z" )
   nScroll := Row()

   /* the window has a cursor of its own, window 0 keeps the screen cursor */
   SetPos( 9, 1 )
   nWindow := WOpen( 5, 10, 15, 60, .T. )
   nNew := Row()
   SetPos( 2, 3 )
   nInside := Row()
   WSelect( 0 )
   nScreen := Row()
   WSelect( nWindow )
   WClose()
   nClosed := Row()

   Scroll()
   SetPos( 0, 0 )

   s_Check( 'SetPos( 3, 10 ): Row() is 3          ', nSet, 3 )
   s_Check( 'DispOut() keeps the row              ', nDispOut, 3 )
   s_Check( 'DispOut() at the right edge: row 4   ', nEdge, 4 )
   s_Check( 'QQOut() wraps to row 6               ', nWrap, 6 )
   s_Check( 'QOut() goes to row 7                 ', nQOut, 7 )
   s_Check( 'DevPos( 8, 20 ), DevOut(): Row() is 8', nSay, 8 )
   s_Check( 'Row below the screen is kept         ', nBelow, MaxRow() + 5 )
   s_Check( 'Negative row becomes 0               ', nAbove, 0 )
   s_Check( 'After the scroll Row() is MaxRow()   ', nScroll, MaxRow() )
   s_Check( 'New window: Row() is 0               ', nNew, 0 )
   s_Check( 'Window row 2                         ', nInside, 2 )
   s_Check( 'Window 0 keeps row 9                 ', nScreen, 9 )
   s_Check( 'After WClose() row 9                 ', nClosed, 9 )
   s_Check( 'Row() is a number                    ', ValType( Row() ), "N" )
   s_Check( 'An argument raises no error          ', s_ErrorCode( {|| Row( "x" ) } ), 0 )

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
