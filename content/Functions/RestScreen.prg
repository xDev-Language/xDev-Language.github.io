/*
 * $DOC$
 * $NAME$
 * RestScreen()
 *
 * $ONELINER$
 * Put an area of the screen saved by SaveScreen() back on the screen
 *
 * $SYNTAX$
 * RestScreen( [nTop], [nLeft], [nBottom], [nRight], cScreen ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the upper left corner of the area, from 0. Without
 * them 0 and 0.
 *
 * `nBottom`, `nRight`: the lower right corner of the area. Without them
 * the last row and the last column of the screen.
 *
 * `cScreen`: the cells, a string from SaveScreen().
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * RestScreen() puts the cells of `cScreen` into the area, row by row from
 * the upper left corner, with their characters and colors. Then the
 * screen shows them, unless DispBegin() holds the output.
 *
 * The corners work as in SaveScreen(): a corner outside the screen is
 * moved to its edge, and `nTop` larger than `nBottom` or `nLeft` larger
 * than `nRight` are swapped.
 *
 * The area needs 12 bytes of `cScreen` for each cell. A shorter string
 * raises an argument error and the screen does not change. With a longer
 * string the cells after the area are not used.
 *
 * The area does not have to have the shape of the saved area. The cells
 * go row by row: one row of 10 saved cells, put into an area of 2 rows and
 * 5 columns, fills the first row with cells 1 to 5 and the second row
 * with cells 6 to 10. Put a saved area back with the same number of
 * columns to keep its shape.
 *
 * A corner beyond the screen is moved to the edge before the cells are
 * put. An area that goes partly beyond the right edge therefore gets
 * fewer columns, and the cells of the next saved row move up into the
 * current row.
 *
 * RestScreen() does not check the bytes of `cScreen`. Any string that is
 * long enough is taken as cells. A string that SaveScreen() did not
 * return gives cells with unexpected characters and colors.
 *
 * In a WOpen() window the coordinates are relative to the window. A
 * string saved in one window can be put back in another window or on the
 * screen.
 *
 * RestScreen() does not move the cursor. The command RESTORE SCREEN FROM
 * of std.ch calls RestScreen( 0, 0, MaxRow(), MaxCol(), cScreen ).
 *
 * $NOTES$
 * RestScreen() needs a screen driver. Without one it raises error 1901,
 * also when an argument is wrong.
 *
 * Argument error 1102 comes when a corner is not a number, when
 * `cScreen` is not a string or is missing, and when `cScreen` is shorter
 * than the area needs. NIL counts as an omitted corner.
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
 * SaveScreen(), DispBegin(), DispEnd(), ScreenAttr(), WOpen(), MaxRow(), MaxCol()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cScreen := SaveScreen()
   LOCAL nCursorRow := Row()
   LOCAL nCursorCol := Col()
   LOCAL cRow, cAll, cBefore, lBack, lCursor, lCopy, lShape, lLonger
   LOCAL nShort, lUnchanged, lAll, nWindow, lWindow, xResult

   Scroll()

   // Ten cells with text and color
   DispOutAt( 2, 0, "0123456789", "W+/B" )
   cRow := SaveScreen( 2, 0, 2, 9 )

   // Clear them and put them back
   Scroll( 2, 0, 2, 9 )
   SetPos( 20, 10 )
   RestScreen( 2, 0, 2, 9, cRow )
   lBack := SaveScreen( 2, 0, 2, 9 ) == cRow
   lCursor := Row() == 20 .AND. Col() == 10

   // The same cells at another place
   RestScreen( 4, 20, 4, 29, cRow )
   lCopy := SaveScreen( 4, 20, 4, 29 ) == cRow

   // Another shape: 2 rows of 5 cells
   RestScreen( 6, 0, 7, 4, cRow )
   lShape := SaveScreen( 6, 0, 6, 4 ) == BLeft( cRow, 60 ) .AND. SaveScreen( 7, 0, 7, 4 ) == BSubStr( cRow, 61 )

   // A longer string: the first 5 cells
   RestScreen( 9, 0, 9, 4, cRow )
   lLonger := SaveScreen( 9, 0, 9, 4 ) == BLeft( cRow, 60 )

   // A shorter string: error 1102, the screen does not change
   cBefore := SaveScreen( 11, 0, 11, 9 )
   nShort := s_ErrorCode( {|| RestScreen( 11, 0, 11, 9, BLeft( cRow, 108 ) ) } )
   lUnchanged := SaveScreen( 11, 0, 11, 9 ) == cBefore

   // The whole screen
   cAll := SaveScreen()
   Scroll()
   RestScreen( 0, 0, MaxRow(), MaxCol(), cAll )
   lAll := SaveScreen() == cAll

   // In a window the coordinates are relative to the window
   nWindow := WOpen( 13, 40, 17, 60, .T. )
   RestScreen( 0, 0, 0, 9, cRow )
   lWindow := SaveScreen( 0, 0, 0, 9 ) == cRow
   WClose()

   xResult := RestScreen( 2, 0, 2, 9, cRow )

   Inkey( 3 )
   Scroll()
   SetPos( 0, 0 )

   s_Check( 'The cells are back                   ', lBack, .T. )
   s_Check( 'The cursor did not move              ', lCursor, .T. )
   s_Check( 'The cells at another place           ', lCopy, .T. )
   s_Check( '10 cells into 2 rows of 5            ', lShape, .T. )
   s_Check( 'A longer string                      ', lLonger, .T. )
   s_Check( 'A shorter string: error 1102         ', nShort, 1102 )
   s_Check( 'A shorter string changes nothing     ', lUnchanged, .T. )
   s_Check( 'The whole screen                     ', lAll, .T. )
   s_Check( 'WOpen() returned window 1            ', nWindow, 1 )
   s_Check( 'In a window                          ', lWindow, .T. )
   s_Check( 'RestScreen() gives NIL               ', xResult, NIL )

   s_Check( 'Without cScreen: error 1102          ', s_ErrorCode( {|| RestScreen( 0, 0, 0, 9 ) } ), 1102 )
   s_Check( 'Number cScreen: error 1102           ', s_ErrorCode( {|| RestScreen( 0, 0, 0, 9, 123 ) } ), 1102 )
   s_Check( 'String nTop: error 1102              ', s_ErrorCode( {|| RestScreen( "0", 0, 0, 9, cRow ) } ), 1102 )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

   RestScreen( 0, 0, MaxRow(), MaxCol(), cScreen )
   SetPos( nCursorRow, nCursorCol )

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
