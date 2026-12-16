/*
 * $DOC$
 * $NAME$
 * MCol()
 *
 * $ONELINER$
 * Get the screen column of the mouse
 *
 * $SYNTAX$
 * MCol() --> nCol
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The column of the cell under the mouse, a whole number. 0 is the left
 * column of the screen, or of the selected window.
 *
 * $DESCRIPTION$
 * MCol() gives the column of the mouse in cells, the same units as Col()
 * and MaxCol(). MRow() gives the row. GtGetMouseXY() gives the position
 * in pixels.
 *
 * MCol() does not look at the pointer itself. It gives the column the
 * driver keeps: the column of the last mouse event the window delivered,
 * or the column set by the last MSetPos(). The events of the mouse are
 * read by Inkey() and the other functions that read keys. MCol() reads no
 * events, so between two calls without Inkey() it gives the same number,
 * also when the mouse has moved.
 *
 * The drivers:
 *
 * - GTWVT keeps the cell of the last mouse message of the window, held
 *   inside the screen. The cell is updated only while the mouse is on
 *   (GtSetMouse( .T. )) and no text is being marked for copying.
 * - GTXWC keeps the cell of the last mouse event, held inside the screen.
 *   The moves of the mouse update it also when the mouse is switched off.
 *   GtGetMouseXY() asks the display for the pointer and updates the cell
 *   as well.
 * - GTSDL3 keeps the cell of the last mouse event, held inside the screen.
 *   It updates the cell while the mouse is on or a selection is being
 *   made.
 * - GTGLFW works as GTSDL3. When the window opens it also takes the cell
 *   of the pointer at that moment.
 * - GTANSI keeps the cell of the last mouse report of the terminal or of
 *   the console. A terminal that reports no mouse leaves it at 0.
 *
 * At the start the column is 0, except in GTGLFW (see above). When there
 * is no mouse, or the mouse is switched off, MCol() still gives the kept
 * column and raises no error. MPresent() tells whether a mouse reports
 * events.
 *
 * GTWVT and GTANSI keep the column given to MSetPos() as it is, also when
 * it lies outside the screen, until the next mouse event. GTXWC, GTSDL3
 * and GTGLFW move it into the screen.
 *
 * Windows of WOpen(): when a window is selected, MCol() counts from the
 * left column of the formatted area of that window (see WFormat()), as
 * the output does. A mouse left of the window gives a negative number, a
 * mouse right of it a number larger than MaxCol(). In window 0 the column
 * is the column of the screen.
 *
 * When a region is set with MSetBounds() or MSetClip(), the column is
 * held inside that region. Without a region, which is the default, the
 * column is given as the driver keeps it.
 *
 * $NOTES$
 * MCol() only reads the column. An argument given to it is ignored and
 * raises no error.
 *
 * MCol() needs a screen driver. Without one it raises error 1901.
 *
 * The example moves the pointer with MSetPos() and puts it back on the
 * cell where it was at the start. GtGetMouseXY() is called first, so that
 * GTXWC gives the cell of the pointer as it is now. A pointer that was
 * outside the window comes back on the nearest cell of the window. The
 * exact columns are checked only in a text driver.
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
 * MRow(), MSetPos(), MSetBounds(), MState(), GtGetMouseXY(), GtIsMouse(), GtSetMouse(), WOpen(), WFormat()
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
   LOCAL nOldRow, nOldCol, nWindow, nInside, nScreen

   /* GTXWC takes the cell of the pointer as it is now */
   GtGetMouseXY( @nX, @nY )
   nOldRow := MRow()
   nOldCol := MCol()

   s_Check( 'MCol() is a number                    ', ValType( nOldCol ), "N" )
   s_Check( 'MCol() is a whole number              ', nOldCol == Int( nOldCol ), .T. )

   MSetPos( 3, 4 )
   s_Check( 'MSetPos( 3, 4 ): column on the screen ', MCol() >= 0 .AND. MCol() <= MaxCol(), .T. )
   IF ! GtIsGraphic()
      s_Check( 'Text terminal gives column 4          ', MCol(), 4 )
   ENDIF

   /* the same mouse, counted from the window and from the screen */
   nWindow := WOpen( 2, 10, 12, 60, .T. )
   nInside := MCol()
   WSelect( 0 )
   nScreen := MCol()
   WSelect( nWindow )
   WClose()
   s_Check( 'In the window the column is 10 less   ', nScreen - nInside, 10 )

   s_Check( 'An argument raises no error           ', s_ErrorCode( {|| MCol( "x" ) } ), 0 )

   /* the pointer goes back to the cell where it was */
   MSetPos( nOldRow, nOldCol )
   IF GtIsGraphic()
      s_Check( 'Column restored inside the screen     ', MCol() >= 0 .AND. MCol() <= MaxCol(), .T. )
   ELSE
      s_Check( 'Column restored                       ', MCol(), nOldCol )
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
