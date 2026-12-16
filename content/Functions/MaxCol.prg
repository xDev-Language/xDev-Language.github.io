/*
 * $DOC$
 * $NAME$
 * MaxCol()
 *
 * $ONELINER$
 * Return the number of the last column of the screen or of the selected window
 *
 * $SYNTAX$
 * MaxCol() --> nCol
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of the last column, an integer. The columns are counted from
 * 0, so the screen has `MaxCol() + 1` columns.
 *
 * $DESCRIPTION$
 * MaxCol() tells how far to the right the program can write. A screen of
 * 80 columns gives 79.
 *
 * When a window of WOpen() is selected, MaxCol() gives the last column of
 * that window, not of the screen. With WFormat() it gives the last column
 * of the usable area of the window. Column 0 is then the left column of
 * that area. After WClose() of the last window, or in window 0 selected
 * with WSelect( 0 ), MaxCol() gives the last column of the whole screen
 * again.
 *
 * The value changes when the screen gets a new size:
 *
 * - SetMode() sets the rows and the columns.
 * - GtSetScreenSize() sets the size of the window in pixels, and the
 *   screen gets as many columns as fit into it.
 * - The user drags the edge of the window, maximizes it or restores it.
 *   A graphic driver takes the new size when it reads the events of the
 *   window, for example in Inkey(). The block of GtSetResizeCallback() and
 *   the key `K_RESIZE` tell the program about it.
 * - GTANSI asks the terminal for its size at every call of MaxCol(). When
 *   the size of the terminal changed, the call itself puts `K_RESIZE` into
 *   the keyboard buffer.
 *
 * MaxRow() and MaxCol() give the size in cells. Col() and SetPos() work
 * with the same columns.
 *
 * $NOTES$
 * MaxCol() takes no argument. An argument given to it is ignored, and
 * there is no argument that gives the size of the screen while a window is
 * selected.
 *
 * MaxCol() needs a screen driver. Without one it raises error 1901.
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
 * MaxRow(), SetMode(), Col(), Scroll(), GtSetScreenSize(), GtSetResizeCallback(), GtGetDesktopCols(), WOpen(), WFormat(), WSelect()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nRows, nCols, nWindow, nInside, nFormatted, lResult

   // The first output opens the window
   QOut( "MaxCol()" )

   nRows := MaxRow() + 1
   nCols := MaxCol() + 1

   s_Check( 'MaxCol() is numeric             ', ValType( MaxCol() ), "N" )
   s_Check( 'At least one column             ', MaxCol() >= 0, .T. )
   s_Check( 'Argument ignored, no error      ', s_ErrorCode( {|| MaxCol( .T. ) } ), 0 )
   s_Check( 'Argument gives the same value   ', MaxCol( .T. ), nCols - 1 )

   // A window from column 5 to column 34 has 30 columns
   nWindow := WOpen( 2, 5, 11, 34, .T. )
   nInside := MaxCol()
   // Two columns less on the left and three on the right
   WFormat( 0, 2, 0, 3 )
   nFormatted := MaxCol()
   WClose()
   s_Check( 'WOpen() gives window 1          ', nWindow, 1 )
   s_Check( 'MaxCol() inside the window      ', nInside, 29 )
   s_Check( 'MaxCol() after WFormat()        ', nFormatted, 24 )
   s_Check( 'The screen again after WClose() ', MaxCol(), nCols - 1 )

   // Four columns more. A terminal may refuse the new size.
   lResult := SetMode( nRows, nCols + 4 )
   s_Check( 'A window takes 4 columns more   ', IIF( GtIsGraphic(), lResult, .T. ), .T. )
   s_Check( 'MaxCol() follows SetMode()      ', MaxCol(), IIF( lResult, nCols + 3, nCols - 1 ) )

   // The original size comes back
   SetMode( nRows, nCols )
   s_Check( 'Columns restored                ', MaxCol(), nCols - 1 )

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
