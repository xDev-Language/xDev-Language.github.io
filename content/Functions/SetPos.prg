/*
 * $DOC$
 * $NAME$
 * SetPos()
 *
 * $ONELINER$
 * Move the cursor to a row and a column
 *
 * $SYNTAX$
 * SetPos( nRow, nCol ) --> nRow
 *
 * $ARGUMENTS$
 * `nRow`: the row to move the cursor to, 0 is the top row.
 *
 * `nCol`: the column to move the cursor to, 0 is the left column.
 *
 * $RETURNS$
 * `nRow` as it was given, without its fraction. It is not changed as the
 * row of the cursor is (see below), so SetPos( -3, 0 ) returns -3. Row()
 * gives the row where the cursor is.
 *
 * $DESCRIPTION$
 * SetPos() moves the cursor of the screen, or of the selected window. The
 * next output of DispOut(), DevOut(), `@ ... SAY`, QOut() and QQOut()
 * starts there. Row() and Col() give the new position.
 *
 * The fraction of `nRow` and `nCol` is dropped. A negative value becomes
 * 0 and a value above 65535 becomes 65535. Every other value is kept as
 * it is, also when it lies outside the screen:
 *
 * - Row() and Col() give the row and the column as they were set, for
 *   example a row larger than MaxRow().
 * - The cursor is not shown while it is outside the screen.
 * - DispOut(), DevOut() and `@ ... SAY` show nothing outside the screen.
 * - QOut() and QQOut() first move the cursor to the nearest cell of the
 *   screen and write from there.
 *
 * DevPos( nRow, nCol ) does the same as SetPos() on the screen. With SET
 * DEVICE TO PRINTER it moves the printhead instead, and the cursor stays
 * where it is. DevPos() returns NIL. SetPos() always moves the cursor of
 * the screen, also with SET DEVICE TO PRINTER.
 *
 * The commands:
 *
 * - `@ nRow, nCol` clears the row from `nCol` to the right edge, then
 *   calls SetPos( nRow, nCol ).
 * - `@ nTop, nLeft CLEAR` and `@ nTop, nLeft CLEAR TO nBottom, nRight`
 *   clear the area, then call SetPos( nTop, nLeft ).
 * - `@ nRow, nCol SAY` calls DevPos( nRow, nCol ) and then DevOut().
 *
 * Windows of WOpen(): when a window is selected, `nRow` and `nCol` count
 * from the top left cell of the formatted area of that window (see
 * WFormat()), as the output does. Every window keeps a cursor of its own,
 * so SetPos() in a window does not move the cursor of window 0 or of the
 * other windows. A position outside the formatted area is kept as well.
 * The cursor is then not shown, and it is also not shown while another
 * window covers its cell.
 *
 * $NOTES$
 * Both arguments must be numbers. A missing argument, or an argument of
 * another type, raises error 1102 and the cursor does not move.
 *
 * SetPos() needs a screen driver. Without one it raises error 1901. This
 * is checked before the arguments.
 *
 * The example keeps the positions in variables first, because the output
 * of the checks moves the cursor too. Then it clears the screen and shows
 * the checks.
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
 * Row(), Col(), DevPos(), SetCursor(), MaxRow(), MaxCol(), SetPosBS(), DispOut(), DispOutAt(), DispOutAtSetPos(), QOut(), QQOut(), MSetPos(), WOpen(), WSelect(), WFormat()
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
   LOCAL xReturn, nRow1, nCol1, xFraction, nRow2, nCol2, xNegative, nRow3, nCol3
   LOCAL nRow4, nCol4, nRow5, nCol5, nLarge, xDevPos, nRow6, nCol6, nRow7, nCol7
   LOCAL nRow8, nCol8, nRow9, nScreenRow, nClosedRow, nClosedCol

   Scroll()

   xReturn := SetPos( 2, 5 )
   nRow1 := Row()
   nCol1 := Col()

   /* the fraction is dropped */
   xFraction := SetPos( 2.9, 5.9 )
   nRow2 := Row()
   nCol2 := Col()

   /* a negative value becomes 0, the return value is the row as given */
   xNegative := SetPos( -3, -1 )
   nRow3 := Row()
   nCol3 := Col()

   /* a position below and right of the screen is kept */
   SetPos( MaxRow() + 3, MaxCol() + 7 )
   nRow4 := Row()
   nCol4 := Col()

   /* QQOut() writes in the last cell, then the screen scrolls up */
   QQOut( "x" )
   nRow5 := Row()
   nCol5 := Col()

   /* a value above 65535 becomes 65535 */
   SetPos( 100000, 5 )
   nLarge := Row()

   xDevPos := DevPos( 4, 6 )
   nRow6 := Row()
   nCol6 := Col()

   // what the command @ 7, 8 does: clear the row from column 8, then SetPos()
   Scroll( 7, 8, 7 )
   SetPos( 7, 8 )
   nRow7 := Row()
   nCol7 := Col()

   /* in a window the position counts from the window */
   nWindow := WOpen( 10, 20, 16, 50, .T. )
   SetPos( 1, 2 )
   nRow8 := Row()
   nCol8 := Col()
   SetPos( 20, 70 )
   nRow9 := Row()
   WSelect( 0 )
   nScreenRow := Row()
   WSelect( nWindow )
   WClose()
   nClosedRow := Row()
   nClosedCol := Col()

   Scroll()
   SetPos( 0, 0 )

   s_Check( 'SetPos( 2, 5 ) returns 2              ', xReturn, 2 )
   s_Check( 'Row() is 2 and Col() is 5             ', nRow1 == 2 .AND. nCol1 == 5, .T. )
   s_Check( 'SetPos( 2.9, 5.9 ) returns 2          ', xFraction, 2 )
   s_Check( 'Fraction dropped: row 2, column 5     ', nRow2 == 2 .AND. nCol2 == 5, .T. )
   s_Check( 'SetPos( -3, -1 ) returns -3           ', xNegative, -3 )
   s_Check( 'Negative values: row 0, column 0      ', nRow3 == 0 .AND. nCol3 == 0, .T. )
   s_Check( 'Row outside the screen is kept        ', nRow4, MaxRow() + 3 )
   s_Check( 'Column outside the screen is kept     ', nCol4, MaxCol() + 7 )
   s_Check( 'QQOut() from outside: row MaxRow()    ', nRow5, MaxRow() )
   s_Check( 'QQOut() from outside: column 0        ', nCol5, 0 )
   s_Check( 'Row 100000 becomes 65535              ', nLarge, 65535 )
   s_Check( 'DevPos( 4, 6 ) returns NIL            ', xDevPos, NIL )
   s_Check( 'DevPos( 4, 6 ): row 4, column 6       ', nRow6 == 4 .AND. nCol6 == 6, .T. )
   s_Check( 'Row 7 cleared: row 7, column 8        ', nRow7 == 7 .AND. nCol7 == 8, .T. )
   s_Check( 'Window: row 1, column 2               ', nRow8 == 1 .AND. nCol8 == 2, .T. )
   s_Check( 'Row outside the window is kept        ', nRow9, 20 )
   s_Check( 'Window 0 keeps row 7                  ', nScreenRow, 7 )
   s_Check( 'After WClose(): row 7, column 8       ', nClosedRow == 7 .AND. nClosedCol == 8, .T. )

   s_Check( 'No arguments: error 1102              ', s_ErrorCode( {|| SetPos() } ), 1102 )
   s_Check( 'One argument: error 1102              ', s_ErrorCode( {|| SetPos( 1 ) } ), 1102 )
   s_Check( 'Text argument: error 1102             ', s_ErrorCode( {|| SetPos( "1", 2 ) } ), 1102 )
   s_Check( 'Logical column: error 1102            ', s_ErrorCode( {|| SetPos( 1, .T. ) } ), 1102 )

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
