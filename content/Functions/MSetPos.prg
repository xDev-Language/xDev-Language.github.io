/*
 * $DOC$
 * $NAME$
 * MSetPos()
 *
 * $ONELINER$
 * Move the mouse to a row and a column
 *
 * $SYNTAX$
 * MSetPos( nRow, nCol ) --> NIL
 *
 * $ARGUMENTS$
 * `nRow`: the row of the cell to move the mouse to, 0 is the top row.
 *
 * `nCol`: the column of the cell to move the mouse to, 0 is the left
 * column.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * MSetPos() sets the cell that MRow() and MCol() return. In the drivers
 * with a window that has a pointer of its own it also moves the real
 * pointer.
 *
 * The drivers:
 *
 * - GTWVT keeps the row and the column for MRow() and MCol() only. The
 *   pointer on the desktop does not move. The numbers are kept as they
 *   are, also outside the screen. The next mouse message of the window
 *   replaces them.
 * - GTXWC moves the pointer to the middle of the cell. A row or column
 *   outside the screen is moved to the nearest cell of the screen first.
 *   Then it asks the display where the pointer is and takes that cell for
 *   MRow() and MCol(). When the display does not move the pointer, MRow()
 *   and MCol() therefore give the cell of the pointer where it stayed.
 * - GTSDL3 moves the row and the column into the screen, keeps them for
 *   MRow() and MCol() and moves the pointer to the middle of the cell.
 * - GTGLFW works as GTSDL3.
 * - GTANSI keeps the row and the column for MRow() and MCol() only, as
 *   they are, also outside the screen. The pointer of the terminal does
 *   not move. The next mouse report of the terminal replaces them.
 *
 * MSetPos() works also while the mouse is switched off with
 * GtSetMouse( .F. ) or MPresent() is `.F.`. GTXWC, GTSDL3 and GTGLFW then
 * still move the pointer. MSetPos() does not show a hidden pointer, see
 * MShow().
 *
 * Windows of WOpen(): when a window is selected, `nRow` and `nCol` count
 * from the top left cell of the formatted area of that window (see
 * WFormat()), as the output does. The position can lie outside the
 * window. In window 0 they are the row and the column of the screen.
 *
 * When a region is set with MSetBounds() or MSetClip(), the row and the
 * column are moved into that region before the driver gets them. Without
 * a region, which is the default, they go to the driver as they are.
 *
 * $NOTES$
 * Both arguments must be numbers. A missing argument, or an argument of
 * another type, raises error 1102 and the mouse does not move.
 *
 * MSetPos() needs a screen driver. Without one it raises error 1901.
 *
 * MRestState() moves the mouse in the same way as MSetPos().
 *
 * The example moves the pointer and puts it back on the cell where it was
 * at the start. GtGetMouseXY() is called first, so that GTXWC gives the
 * cell of the pointer as it is now. A pointer that was outside the window
 * comes back on the nearest cell of the window. The exact cells are
 * checked only in a text driver.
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
 * MRow(), MCol(), MSetBounds(), MRestState(), GtGetMouseXY(), GtIsMouse(), GtSetMouse(), WOpen(), WFormat()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nX := 0
   LOCAL nY := 0
   LOCAL nOldRow, nOldCol, nWindow, nRow, nCol

   /* GTXWC takes the cell of the pointer as it is now */
   GtGetMouseXY( @nX, @nY )
   nOldRow := MRow()
   nOldCol := MCol()

   s_Check( 'MSetPos( 5, 7 ) is NIL               ', MSetPos( 5, 7 ), NIL )
   IF GtIsGraphic()
      s_Check( 'Row inside the screen                ', MRow() >= 0 .AND. MRow() <= MaxRow(), .T. )
      s_Check( 'Column inside the screen             ', MCol() >= 0 .AND. MCol() <= MaxCol(), .T. )
   ELSE
      s_Check( 'Text terminal: MRow() is 5           ', MRow(), 5 )
      s_Check( 'Text terminal: MCol() is 7           ', MCol(), 7 )
      MSetPos( -3, 2 )
      s_Check( 'Text terminal keeps row -3           ', MRow(), -3 )
   ENDIF

   /* in a window the cell counts from the window */
   nWindow := WOpen( 4, 20, 14, 70, .T. )
   MSetPos( 1, 2 )
   nRow := MRow()
   nCol := MCol()
   WSelect( 0 )
   s_Check( 'Window row 1 is screen row 4 more    ', MRow() - nRow, 4 )
   s_Check( 'Window column 2 is screen column 20+ ', MCol() - nCol, 20 )
   IF ! GtIsGraphic()
      s_Check( 'Text terminal: screen row 5          ', MRow(), 5 )
      s_Check( 'Text terminal: screen column 22      ', MCol(), 22 )
   ENDIF
   WSelect( nWindow )
   WClose()

   s_Check( 'No arguments: error 1102             ', s_ErrorCode( {|| MSetPos() } ), 1102 )
   s_Check( 'One argument: error 1102             ', s_ErrorCode( {|| MSetPos( 1 ) } ), 1102 )
   s_Check( 'Text argument: error 1102            ', s_ErrorCode( {|| MSetPos( "1", 2 ) } ), 1102 )

   /* the pointer goes back to the cell where it was */
   MSetPos( nOldRow, nOldCol )
   IF ! GtIsGraphic()
      s_Check( 'Cell restored                        ', MRow() == nOldRow .AND. MCol() == nOldCol, .T. )
   ENDIF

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
