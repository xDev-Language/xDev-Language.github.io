/*
 * $DOC$
 * $NAME$
 * Col()
 *
 * $ONELINER$
 * Get the column of the cursor on the screen
 *
 * $SYNTAX$
 * Col() --> nCol
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The column of the cursor, a whole number from 0 to 65535. 0 is the left
 * column of the screen, or of the selected window.
 *
 * $DESCRIPTION$
 * Col() gives the column of the cursor in cells, the same units as
 * MaxCol() and MCol(). Row() gives the row. The cursor is the cell where
 * the next output of DispOut(), DevOut(), `@ ... SAY`, QOut() and QQOut()
 * starts.
 *
 * Every character of the output takes one cell and moves the cursor one
 * column to the right. The text is UTF-8, so a letter of two or more
 * bytes is one column, and a wide character, for example of an East Asian
 * script, is one column too. A character above U+FFFF is shown as U+FFFD
 * in one cell.
 *
 * How the commands and functions move the column:
 *
 * - SetPos( nRow, nCol ) and DevPos( nRow, nCol ) put the cursor on
 *   `nCol`. The command `@ nRow, nCol` clears the row from `nCol` to the
 *   right edge and then calls SetPos().
 * - DispOut(), DevOut() and `@ ... SAY` leave the cursor right after the
 *   text, in the same row. The text stops at the right edge. Then Col()
 *   is MaxCol() + 1, and more output with DispOut() shows nothing and
 *   leaves Col() at MaxCol() + 1.
 * - DispOutAt() leaves the cursor after its text while DispOutAtSetPos()
 *   is on, which is the default.
 * - QOut() first goes to column 0 of the next row, then writes its
 *   values. QQOut() writes from the cursor. After a character in the last
 *   column both go on in column 0 of the next row. CR goes to column 0,
 *   LF to column 0 of the next row, tab writes spaces up to the next
 *   column that is a multiple of 8, and backspace moves one column to the
 *   left and erases that cell. A backspace in column 0 goes to the last
 *   column of the row above.
 *
 * Col() gives the column as it was set, also when it lies right of the
 * screen and is larger than MaxCol(). Such a cursor is not shown. Col()
 * is never negative, SetPos() makes a negative column 0. QOut() and
 * QQOut() first move a cursor outside the screen to the nearest cell of
 * the screen. DispOut() writes nothing in a column outside the screen.
 *
 * Windows of WOpen(): when a window is selected, Col() counts from the
 * left column of the formatted area of that window (see WFormat()), as
 * the output does. Every window keeps a cursor of its own, a new window
 * starts in row 0 and column 0, and window 0 keeps the cursor of the
 * screen. In a window QOut() and QQOut() go on in the next row at the
 * right edge of the window.
 *
 * $NOTES$
 * Col() only reads the column. An argument given to it is ignored and
 * raises no error.
 *
 * Col() needs a screen driver. Without one it raises error 1901.
 *
 * SetPosBS() moves the cursor one column to the right.
 *
 * The example keeps the columns in variables first, because the output of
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
 * Row(), SetPos(), MaxCol(), DevPos(), SetPosBS(), DispOut(), DispOutAt(), DispOutAtSetPos(), QOut(), QQOut(), MCol(), WOpen(), WFormat()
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
   LOCAL nSet, nText, nUtf8, nWide, nEdge, nPast, nTab, nBack, nQOut
   LOCAL nSay, nPict, nAt, nLeft, nRight, nInside, nWrapRow, nWrapCol

   Scroll()

   SetPos( 2, 10 )
   nSet := Col()

   DispOut( "abc" )
   nText := Col()

   /* one column for each character, also for a letter of two bytes */
   DispOut( "żółw" )
   nUtf8 := Col()

   /* a wide character is one column too */
   DispOut( "日本" )
   nWide := Col()

   /* DispOut() stops at the right edge */
   SetPos( 3, MaxCol() - 1 )
   DispOut( "abcd" )
   nEdge := Col()
   DispOut( "x" )
   nPast := Col()

   /* tab goes to the next multiple of 8, backspace goes back one column */
   SetPos( 4, 3 )
   QQOut( Chr( 9 ) )
   nTab := Col()
   QQOut( "ab" + Chr( 8 ) )
   nBack := Col()

   /* QOut() starts in column 0 of the next row */
   QOut( "abc" )
   nQOut := Col()

   DevPos( 6, 20 )
   DevOut( "Hi" )
   nSay := Col()

   DevPos( 7, 20 )
   DevOutPict( 12, "999" )
   nPict := Col()

   DispOutAt( 8, 30, "xyz" )
   nAt := Col()

   /* a negative column becomes 0, a column right of the screen is kept */
   SetPos( 0, -4 )
   nLeft := Col()
   SetPos( 0, MaxCol() + 10 )
   nRight := Col()

   /* in a window the column counts from the window */
   nWindow := WOpen( 5, 10, 15, 60, .T. )
   SetPos( 1, 4 )
   nInside := Col()
   SetPos( 1, MaxCol() - 1 )
   QQOut( "abc" )
   nWrapRow := Row()
   nWrapCol := Col()
   WClose()

   Scroll()
   SetPos( 0, 0 )

   s_Check( 'SetPos( 2, 10 ): Col() is 10         ', nSet, 10 )
   s_Check( 'DispOut( "abc" ): Col() is 13        ', nText, 13 )
   s_Check( 'Four letters of UTF-8: Col() is 17   ', nUtf8, 17 )
   s_Check( 'Two wide characters: Col() is 19     ', nWide, 19 )
   s_Check( 'DispOut() at the edge: MaxCol() + 1  ', nEdge, MaxCol() + 1 )
   s_Check( 'More DispOut(): still MaxCol() + 1   ', nPast, MaxCol() + 1 )
   s_Check( 'Tab from column 3: Col() is 8        ', nTab, 8 )
   s_Check( 'Two letters and backspace: 9         ', nBack, 9 )
   s_Check( 'QOut( "abc" ): Col() is 3            ', nQOut, 3 )
   s_Check( 'DevOut( "Hi" ) at 20: Col() is 22    ', nSay, 22 )
   s_Check( 'DevOutPict() "999": Col() is 23      ', nPict, 23 )
   s_Check( 'DispOutAt( 8, 30, "xyz" ): 33        ', nAt, 33 )
   s_Check( 'Negative column becomes 0            ', nLeft, 0 )
   s_Check( 'Column right of the screen is kept   ', nRight, MaxCol() + 10 )
   s_Check( 'Window column 4                      ', nInside, 4 )
   s_Check( 'QQOut() wraps in the window: row 2   ', nWrapRow, 2 )
   s_Check( 'QQOut() wraps in the window: col 1   ', nWrapCol, 1 )
   s_Check( 'An argument raises no error          ', s_ErrorCode( {|| Col( "x" ) } ), 0 )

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
