/*
 * $DOC$
 * $NAME$
 * MaxRow()
 *
 * $ONELINER$
 * Return the number of the last row of the screen or of the selected window
 *
 * $SYNTAX$
 * MaxRow() --> nRow
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of the last row, an integer. The rows are counted from 0,
 * so the screen has `MaxRow() + 1` rows.
 *
 * $DESCRIPTION$
 * MaxRow() tells how far down the program can write. A screen of 25 rows
 * gives 24.
 *
 * When a window of WOpen() is selected, MaxRow() gives the last row of
 * that window, not of the screen. With WFormat() it gives the last row of
 * the usable area of the window. Row 0 is then the top row of that area.
 * After WClose() of the last window, or in window 0 selected with
 * WSelect( 0 ), MaxRow() gives the last row of the whole screen again.
 *
 * The value changes when the screen gets a new size:
 *
 * - SetMode() sets the rows and the columns.
 * - GtSetScreenSize() sets the size of the window in pixels, and the
 *   screen gets as many rows as fit into it.
 * - The user drags the edge of the window, maximizes it or restores it.
 *   A graphic driver takes the new size when it reads the events of the
 *   window, for example in Inkey(). The block of GtSetResizeCallback() and
 *   the key `K_RESIZE` tell the program about it.
 * - GTANSI asks the terminal for its size at every call of MaxRow(). When
 *   the size of the terminal changed, the call itself puts `K_RESIZE` into
 *   the keyboard buffer.
 *
 * MaxRow() and MaxCol() give the size in cells. Row() and SetPos() work
 * with the same rows.
 *
 * $NOTES$
 * MaxRow() takes no argument. An argument given to it is ignored, and
 * there is no argument that gives the size of the screen while a window is
 * selected.
 *
 * MaxRow() needs a screen driver. Without one it raises error 1901.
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
 * MaxCol(), SetMode(), Row(), Scroll(), GtSetScreenSize(), GtSetResizeCallback(), GtGetDesktopRows(), WOpen(), WFormat(), WSelect()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nRows, nCols, nWindow, nInside, lResult

   // The first output opens the window
   QOut( "MaxRow()" )

   nRows := MaxRow() + 1
   nCols := MaxCol() + 1

   s_Check( 'MaxRow() is numeric             ', ValType( MaxRow() ), "N" )
   s_Check( 'At least one row                ', MaxRow() >= 0, .T. )
   s_Check( 'Argument ignored, no error      ', s_ErrorCode( {|| MaxRow( .T. ) } ), 0 )
   s_Check( 'Argument gives the same value   ', MaxRow( .T. ), nRows - 1 )

   // A window from row 2 to row 11 has 10 rows
   nWindow := WOpen( 2, 5, 11, 34, .T. )
   nInside := MaxRow()
   WClose()
   s_Check( 'WOpen() gives window 1          ', nWindow, 1 )
   s_Check( 'MaxRow() inside the window      ', nInside, 9 )
   s_Check( 'The screen again after WClose() ', MaxRow(), nRows - 1 )

   // Two rows more. A terminal may refuse the new size.
   lResult := SetMode( nRows + 2, nCols )
   s_Check( 'A window takes two rows more    ', IIF( GtIsGraphic(), lResult, .T. ), .T. )
   s_Check( 'MaxRow() follows SetMode()      ', MaxRow(), IIF( lResult, nRows + 1, nRows - 1 ) )

   // The original size comes back
   SetMode( nRows, nCols )
   s_Check( 'Rows restored                   ', MaxRow(), nRows - 1 )

   // Wait for a key so that a graphic window stays open
   Inkey( 0 )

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
