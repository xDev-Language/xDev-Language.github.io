/*
 * $DOC$
 * $NAME$
 * GtSetResizeFont()
 *
 * $ONELINER$
 * Set whether a new size of the window changes the font or the rows
 *
 * $SYNTAX$
 * GtSetResizeFont( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` makes a new size of the window change the size of the
 * cells, `.F.` makes it change the number of rows and columns.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * When the user drags the edge of the window, the driver has two ways to
 * fill the new area:
 *
 * - With `.F.`, the mode at start, the cells keep their size and the
 *   screen gets as many rows and columns as fit into the window. MaxRow()
 *   and MaxCol() change and the program gets the key `K_RESIZE`.
 * - With `.T.` the screen keeps its rows and columns and the font grows
 *   or shrinks until the cells fill the window. MaxRow() and MaxCol() stay
 *   the same.
 *
 * GtIsResizeFont() returns the new mode at once. The mode also decides
 * what GtSetScreenSize() changes.
 *
 * - GTWVT makes the font again in the largest size whose cells fit into
 *   the window, at least 4 by 8 pixels. It does this also when the window
 *   is maximized or goes to full screen. It puts no `K_RESIZE` into the
 *   keyboard buffer and does not call the block of GtSetResizeCallback()
 *   for this change.
 * - GTXWC divides the size of the window by the columns and the rows and
 *   gives each cell that size, from 1 to 256 pixels. It puts `K_RESIZE`
 *   into the keyboard buffer. At once it tells the window manager the
 *   smallest and the largest size of the window in the new mode.
 * - GTSDL3 and GTGLFW have one font of a fixed size. They ignore the call
 *   and always change the rows and columns.
 * - GTANSI has no window and does nothing.
 *
 * $NOTES$
 * The mode does not change the window by itself. It works the next time
 * the window gets a new size. GtSetResizeStep() decides whether the window
 * then shrinks to whole cells.
 *
 * GtSetResizeFont() needs a screen driver. Without one it raises error
 * 1901. `lOn` that is missing or not a logical value raises argument
 * error 1102, also without a screen driver.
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
 * GtIsResizeFont(), GtSetResizeStep(), GtSetResizable(), GtSetScreenSize(), GtSetResizeCallback(), GtSetFont(), GtGetFontSize(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsResizeFont()
   LOCAL nRows, nCols, nWidth, nHeight, nCellWidth, nCellHeight

   s_Check( 'GtSetResizeFont( .T. ) is NIL   ', GtSetResizeFont( .T. ), NIL )
   s_Check( 'Font mode only with a window    ', GtIsResizeFont(), GtIsGraphic() )

   // In the mode of the font a larger screen keeps its rows and columns
   nRows := MaxRow() + 1
   nCols := MaxCol() + 1
   nWidth := GtGetScreenWidth()
   nHeight := GtGetScreenHeight()
   nCellWidth := Int( nWidth / nCols )
   nCellHeight := Int( nHeight / nRows )
   IF GtIsGraphic()
      GtSetScreenSize( nWidth + 3 * nCellWidth, nHeight + 3 * nCellHeight )
   ENDIF
   s_Check( 'Rows kept in font mode          ', MaxRow() + 1, nRows )
   s_Check( 'Columns kept in font mode       ', MaxCol() + 1, nCols )
   IF GtIsGraphic()
      // The old size gives the cells their old size again
      GtSetScreenSize( nWidth, nHeight )
   ENDIF

   GtSetResizeFont( .F. )
   s_Check( 'Rows mode again                 ', GtIsResizeFont(), .F. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetResizeFont() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetResizeFont( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetResizeFont( 1 ) } ), 1102 )
   s_Check( 'An error keeps the mode         ', GtIsResizeFont(), .F. )

   GtSetResizeFont( lOld )
   s_Check( 'Mode restored                   ', GtIsResizeFont(), lOld )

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
