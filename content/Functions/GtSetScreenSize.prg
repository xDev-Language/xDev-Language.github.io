/*
 * $DOC$
 * $NAME$
 * GtSetScreenSize()
 *
 * $ONELINER$
 * Set the size of the screen in pixels
 *
 * $SYNTAX$
 * GtSetScreenSize( nWidth, nHeight ) --> NIL
 *
 * $ARGUMENTS$
 * `nWidth`: the new width of the screen in pixels.
 *
 * `nHeight`: the new height of the screen in pixels.
 *
 * Both are given in the pixels in which GtGetScreenWidth() and
 * GtGetScreenHeight() return the size. A decimal part is cut off.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetScreenSize() gives the window a new size in pixels, as if the user
 * had dragged its edge. SetMode() does the opposite: it takes the number
 * of rows and columns and the window follows them.
 *
 * What the new size changes depends on GtSetResizeFont():
 *
 * - In the mode of rows and columns, the mode at start, the cells keep
 *   their size. The screen gets as many rows as the height holds whole
 *   cells and as many columns as the width holds. MaxRow() and MaxCol()
 *   return the new values and the program gets the key `K_RESIZE`.
 * - In the mode of the font, which only GTWVT and GTXWC have, the screen
 *   keeps its rows and columns and the cells change their size to fill
 *   the new area.
 *
 * The screen is made of whole cells, so GtGetScreenWidth() and
 * GtGetScreenHeight() can return less than was asked for. With
 * GtSetResizeStep( .T. ) the window also takes the size of its cells.
 *
 * A width or a height of 0 or less changes nothing.
 *
 * - GTWVT takes logical pixels, the pixels of a display at 100% scale, and
 *   gives the inside of the window that size. It does nothing when the
 *   window is maximized, in full screen or not open yet. In the mode of
 *   rows and columns it calls the block of GtSetResizeCallback() at once.
 * - GTXWC takes pixels. It changes the rows and columns or the cells at
 *   once and asks the window manager for the new size of the window. The
 *   rows and the columns stay from 1 to 256. A width or a height above
 *   65535 changes nothing.
 * - GTSDL3 and GTGLFW take logical pixels and have cells of 9 by 18. They
 *   always change the rows and columns. GTGLFW ignores a size of more than
 *   256 rows or columns.
 * - GTANSI has no window and does nothing.
 *
 * $NOTES$
 * The rows and columns change only between whole cells, so a small change
 * of the size can leave MaxRow() and MaxCol() as they were.
 *
 * GtSetScreenSize() needs a screen driver. Without one it raises error
 * 1901. `nWidth` or `nHeight` that is missing or not a number raises
 * argument error 1102, also without a screen driver.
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
 * GtGetScreenWidth(), GtGetScreenHeight(), GtSetResizeFont(), GtSetResizeStep(), GtSetResizeCallback(), GtGetWindowWidth(), GtGetWindowHeight(), GtSetFont(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nRows, nCols, nWidth, nHeight, nCellWidth, nCellHeight

   // The first output opens the window
   QOut( "GtSetScreenSize()" )

   nRows := MaxRow() + 1
   nCols := MaxCol() + 1
   nWidth := GtGetScreenWidth()
   nHeight := GtGetScreenHeight()
   nCellWidth := Int( nWidth / nCols )
   nCellHeight := Int( nHeight / nRows )

   // Three cells more in each direction
   s_Check( 'GtSetScreenSize() gives NIL     ', GtSetScreenSize( nWidth + 3 * nCellWidth, nHeight + 3 * nCellHeight ), NIL )
   s_Check( 'More rows with a window         ', MaxRow() + 1 > nRows, GtIsGraphic() )
   s_Check( 'More columns with a window      ', MaxCol() + 1 > nCols, GtIsGraphic() )

   // SetMode() gives back the exact rows and columns
   SetMode( nRows, nCols )
   s_Check( 'SetMode() restores the rows     ', MaxRow() + 1, nRows )
   s_Check( 'SetMode() restores the columns  ', MaxCol() + 1, nCols )

   GtSetScreenSize( 0, 0 )
   s_Check( 'Size 0 keeps the rows           ', MaxRow() + 1, nRows )
   s_Check( 'Size 0 keeps the columns        ', MaxCol() + 1, nCols )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetScreenSize() } ), 1102 )
   s_Check( 'One argument: error 1102        ', s_ErrorCode( {|| GtSetScreenSize( 800 ) } ), 1102 )
   s_Check( 'String: error 1102              ', s_ErrorCode( {|| GtSetScreenSize( "800", 600 ) } ), 1102 )
   s_Check( 'An error keeps the rows         ', MaxRow() + 1, nRows )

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
