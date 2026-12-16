/*
 * $DOC$
 * $NAME$
 * SetMode()
 *
 * $ONELINER$
 * Change the screen to a given number of rows and columns
 *
 * $SYNTAX$
 * SetMode( [nRows], [nCols] ) --> lSuccess
 *
 * $ARGUMENTS$
 * `nRows`: the new number of rows of the screen.
 *
 * `nCols`: the new number of columns of the screen.
 *
 * A missing argument, or one that is not a number, keeps the current rows
 * or columns. A decimal part is cut off. A number below 1, also 0.5, or
 * above 65535 makes SetMode() fail.
 *
 * $RETURNS$
 * `.T.` when the screen has the new size, `.F.` when the driver refused
 * it. After `.F.` the size is normally the same as before.
 *
 * $DESCRIPTION$
 * SetMode() gives the screen a new number of rows and columns. MaxRow()
 * and MaxCol() return the new values at once. GtSetScreenSize() does the
 * opposite: it takes the size of the window in pixels, and the rows and
 * columns follow it.
 *
 * The screen keeps its contents in the top left corner. New cells are
 * empty and have the standard color of SetColor(). The cursor keeps its
 * place, see Row(), Col() and SetPos().
 *
 * SetMode() with the current rows and columns changes nothing and returns
 * `.T.`, except in GTANSI when the output is not a terminal.
 *
 * What each driver does:
 *
 * - GTWVT gives the window the size of the new rows and columns in the
 *   current font. A window larger than the work area of the desktop is
 *   made as large as the work area and its cells get smaller. When the
 *   window is maximized, in full screen or not resizable, see
 *   GtSetResizable(), the window keeps its size and gets a font that fits
 *   the new rows and columns. `.F.` when there is no such font. Before
 *   the first output opens the window, SetMode() only sets the size of
 *   the window that will open. GTWVT has no upper limit of its own.
 * - GTXWC allows 1 to 256 rows and columns, and a window of at most 65535
 *   pixels in each direction. It changes the rows and columns at once and
 *   asks the window manager for the new size of the window.
 * - GTGLFW allows 1 to 256 rows and columns and sizes the window to cells
 *   of 9 by 18 logical pixels. In full screen the window keeps its size.
 * - GTSDL3 sizes the window to cells of 9 by 18 logical pixels and always
 *   returns `.T.`. It has no upper limit of its own.
 * - GTANSI cannot draw a window. In the console of Windows it changes the
 *   buffer and the window of the console, up to the largest size the
 *   console allows. On Linux it sends the terminal the request to change
 *   its size and waits about a tenth of a second for the new size. Many
 *   terminals ignore the request. GTANSI returns `.T.` only when the
 *   terminal really has the new size.
 *
 * The graphic drivers put the key `K_RESIZE` into the keyboard buffer when
 * the rows or the columns changed. GTANSI does the same and runs the block
 * of GtSetResizeCallback() at the next reading of the keyboard. GTXWC can
 * run the block later, when the window manager reports the size of the
 * window.
 *
 * When the system gives the window another size than asked, for example
 * because it is maximized or does not fit the desktop, GTXWC, GTSDL3 and
 * GTGLFW take the rows and columns of the real size when they next read
 * the events of the window.
 *
 * While a window of WOpen() is selected, SetMode() changes the whole
 * screen. Window 0 takes the new size. The selected window keeps its
 * size, so MaxRow() and MaxCol() inside it stay the same.
 *
 * $NOTES$
 * SetMode() raises no error for arguments of a wrong type. It ignores
 * them.
 *
 * SetMode() needs a screen driver. Without one it raises error 1901.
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
 * MaxRow(), MaxCol(), GtSetScreenSize(), GtSetResizeCallback(), GtSetResizable(), GtSetResizeFont(), GtSetFullScreen(), GtGetDesktopRows(), GtGetDesktopCols(), WOpen()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nRows, nCols, lResult

   // The first output opens the window
   QOut( "SetMode()" )

   nRows := MaxRow() + 1
   nCols := MaxCol() + 1

   s_Check( 'The same size gives .T.         ', SetMode( nRows, nCols ), .T. )
   s_Check( 'No argument gives .T.           ', SetMode(), .T. )
   s_Check( 'String ignored, no error        ', s_ErrorCode( {|| SetMode( "x", nCols ) } ), 0 )
   s_Check( 'String keeps the rows, .T.      ', SetMode( "x", nCols ), .T. )

   s_Check( '0 rows gives .F.                ', SetMode( 0, nCols ), .F. )
   s_Check( '0.5 rows gives .F.              ', SetMode( 0.5, nCols ), .F. )
   s_Check( '-1 columns gives .F.            ', SetMode( nRows, -1 ), .F. )
   s_Check( '65536 columns gives .F.         ', SetMode( nRows, 65536 ), .F. )
   s_Check( '.F. keeps the rows              ', MaxRow() + 1, nRows )
   s_Check( '.F. keeps the columns           ', MaxCol() + 1, nCols )

   // Two rows and four columns more, the decimal part is cut off.
   // A terminal may refuse the new size.
   lResult := SetMode( nRows + 2.9, nCols + 4 )
   s_Check( 'A window takes the new size     ', IIF( GtIsGraphic(), lResult, .T. ), .T. )
   s_Check( 'The rows follow SetMode()       ', MaxRow() + 1, IIF( lResult, nRows + 2, nRows ) )
   s_Check( 'The columns follow SetMode()    ', MaxCol() + 1, IIF( lResult, nCols + 4, nCols ) )

   // Inside a window SetMode() changes the screen, not the window
   WOpen( 2, 5, 11, 34, .T. )
   lResult := SetMode( nRows, nCols )
   s_Check( 'SetMode() inside a window       ', lResult, .T. )
   s_Check( 'The window keeps its rows       ', MaxRow(), 9 )
   s_Check( 'The window keeps its columns    ', MaxCol(), 29 )
   WClose()

   s_Check( 'Rows restored                   ', MaxRow() + 1, nRows )
   s_Check( 'Columns restored                ', MaxCol() + 1, nCols )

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
