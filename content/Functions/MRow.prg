/*
 * $DOC$
 * $NAME$
 * MRow()
 *
 * $ONELINER$
 * Get the screen row of the mouse
 *
 * $SYNTAX$
 * MRow() --> nRow
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The row of the cell under the mouse, a whole number. 0 is the top row
 * of the screen, or of the selected window.
 *
 * $DESCRIPTION$
 * MRow() gives the row of the mouse in cells, the same units as Row()
 * and MaxRow(). MCol() gives the column. GtGetMouseXY() gives the
 * position in pixels.
 *
 * MRow() does not look at the pointer itself. It gives the row the driver
 * keeps: the row of the last mouse event the window delivered, or the row
 * set by the last MSetPos(). The events of the mouse are read by Inkey()
 * and the other functions that read keys. MRow() reads no events, so
 * between two calls without Inkey() it gives the same number, also when
 * the mouse has moved.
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
 * At the start the row is 0, except in GTGLFW (see above). When there is
 * no mouse, or the mouse is switched off, MRow() still gives the kept row
 * and raises no error. MPresent() tells whether a mouse reports events.
 *
 * GTWVT and GTANSI keep the row given to MSetPos() as it is, also when it
 * lies outside the screen, until the next mouse event. GTXWC, GTSDL3 and
 * GTGLFW move it into the screen.
 *
 * Windows of WOpen(): when a window is selected, MRow() counts from the
 * top row of the formatted area of that window (see WFormat()), as the
 * output does. A mouse above the window gives a negative number, a mouse
 * below it a number larger than MaxRow(). In window 0 the row is the row
 * of the screen.
 *
 * When a region is set with MSetBounds() or MSetClip(), the row is held
 * inside that region. Without a region, which is the default, the row is
 * given as the driver keeps it.
 *
 * $NOTES$
 * MRow() only reads the row. An argument given to it is ignored and
 * raises no error.
 *
 * MRow() needs a screen driver. Without one it raises error 1901.
 *
 * The example moves the pointer with MSetPos() and puts it back on the
 * cell where it was at the start. GtGetMouseXY() is called first, so that
 * GTXWC gives the cell of the pointer as it is now. A pointer that was
 * outside the window comes back on the nearest cell of the window. The
 * exact rows are checked only in a text driver.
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
 * MCol(), MSetPos(), MSetBounds(), MState(), GtGetMouseXY(), GtIsMouse(), GtSetMouse(), WOpen(), WFormat()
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

   s_Check( 'MRow() is a number                 ', ValType( nOldRow ), "N" )
   s_Check( 'MRow() is a whole number           ', nOldRow == Int( nOldRow ), .T. )

   MSetPos( 3, 4 )
   s_Check( 'MSetPos( 3, 4 ): row on the screen ', MRow() >= 0 .AND. MRow() <= MaxRow(), .T. )
   IF ! GtIsGraphic()
      s_Check( 'Text terminal gives row 3          ', MRow(), 3 )
   ENDIF

   /* the same mouse, counted from the window and from the screen */
   nWindow := WOpen( 2, 10, 12, 60, .T. )
   nInside := MRow()
   WSelect( 0 )
   nScreen := MRow()
   WSelect( nWindow )
   WClose()
   s_Check( 'In the window the row is 2 less    ', nScreen - nInside, 2 )

   s_Check( 'An argument raises no error        ', s_ErrorCode( {|| MRow( "x" ) } ), 0 )

   /* the pointer goes back to the cell where it was */
   MSetPos( nOldRow, nOldCol )
   IF GtIsGraphic()
      s_Check( 'Row restored inside the screen     ', MRow() >= 0 .AND. MRow() <= MaxRow(), .T. )
   ELSE
      s_Check( 'Row restored                       ', MRow(), nOldRow )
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
