/*
 * $DOC$
 * $NAME$
 * GtSetResizeCallback()
 *
 * $ONELINER$
 * Set a block that runs after the size of the screen changed
 *
 * $SYNTAX$
 * GtSetResizeCallback( [bResize] ) --> NIL
 *
 * $ARGUMENTS$
 * `bResize`: the block to run after the size of the screen changed.
 * Without it, or with NIL, the block set before is removed.
 *
 * $RETURNS$
 * NIL. The block set before is not returned.
 *
 * $DESCRIPTION$
 * GtSetResizeCallback() lets the program draw its screen again as soon as
 * the window gets a new size, also while the user still drags its edge.
 * The block gets no arguments. The value it returns is ignored. MaxRow()
 * and MaxCol() already return the new size when it runs.
 *
 * A new block replaces the old one. Only one block is set at a time.
 *
 * The key `K_RESIZE` still comes into the keyboard buffer as well. READ
 * draws its Gets again on that key, the rest of the screen is the work of
 * the program.
 *
 * When the block runs depends on the driver:
 *
 * - GTWVT runs it while the user drags the edge, every time the size of
 *   the window changes, and after the window was maximized or restored.
 *   It also runs it for GtSetScreenSize(). In the mode of
 *   GtSetResizeFont( .T. ) GTWVT does not run it.
 * - GTXWC runs it at the next reading of the keyboard after the window
 *   manager reported the size of the window, also when the rows and the
 *   columns stayed the same.
 * - GTSDL3 and GTGLFW run it when the rows or the columns changed. GTSDL3
 *   does it also while the user drags the edge.
 * - GTANSI runs it at the next reading of the keyboard after the terminal
 *   changed its size.
 *
 * $NOTES$
 * The block does not run again while it runs, so a change of the size
 * inside the block does not call it a second time.
 *
 * An error or a BREAK inside the block does not stop the driver. It is
 * raised later, at the next reading of the keyboard, for example in
 * Inkey().
 *
 * GtSetResizeCallback() needs a screen driver. Without one it raises
 * error 1901. `bResize` that is neither a block nor NIL raises argument
 * error 1102, also without a screen driver, and the old block stays.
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
 * GtSetScreenSize(), GtSetResizeFont(), GtSetResizeStep(), GtSetResizable(), GtGetScreenWidth(), GtGetScreenHeight(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // aSeen[ 1 ] counts the calls, aSeen[ 2 ] keeps the first argument
   LOCAL aSeen := { 0, NIL }
   LOCAL nRows, nCols, nCalls

   // The first output opens the window
   QOut( "GtSetResizeCallback()" )

   nRows := MaxRow() + 1
   nCols := MaxCol() + 1

   s_Check( 'GtSetResizeCallback( b ) is NIL ', GtSetResizeCallback( {| xFirst | aSeen[ 1 ] := aSeen[ 1 ] + 1, aSeen[ 2 ] := xFirst } ), NIL )

   s_Resize( aSeen )
   s_Check( 'The block ran with a window     ', aSeen[ 1 ] > 0, GtIsGraphic() )
   s_Check( 'The block got no argument       ', aSeen[ 2 ], NIL )

   s_Check( 'GtSetResizeCallback() is NIL    ', GtSetResizeCallback(), NIL )
   nCalls := aSeen[ 1 ]
   s_Resize( aSeen )
   s_Check( 'No call after the removal       ', aSeen[ 1 ], nCalls )

   s_Check( 'NIL is allowed                  ', s_ErrorCode( {|| GtSetResizeCallback( NIL ) } ), 0 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetResizeCallback( 1 ) } ), 1102 )
   s_Check( 'String: error 1102              ', s_ErrorCode( {|| GtSetResizeCallback( "x" ) } ), 1102 )

   // The screen gets its rows and columns back
   SetMode( nRows, nCols )
   s_Check( 'Rows restored                   ', MaxRow() + 1, nRows )
   s_Check( 'Columns restored                ', MaxCol() + 1, nCols )

   // Wait for a key so that a graphic window stays open
   Inkey( 0 )

RETURN

// Make the screen three cells wider and higher, then wait up to a second for the block
STATIC PROCEDURE s_Resize( aSeen )

   LOCAL nCalls := aSeen[ 1 ]
   LOCAL nWidth := GtGetScreenWidth()
   LOCAL nHeight := GtGetScreenHeight()
   LOCAL nTry

   IF GtIsGraphic()
      GtSetScreenSize( nWidth + 3 * Int( nWidth / ( MaxCol() + 1 ) ), nHeight + 3 * Int( nHeight / ( MaxRow() + 1 ) ) )
      FOR nTry := 1 TO 10
         IF aSeen[ 1 ] > nCalls
            EXIT
         ENDIF
         Inkey( 0.1 )
      NEXT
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
