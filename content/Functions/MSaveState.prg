/*
 * $DOC$
 * $NAME$
 * MSaveState()
 *
 * $ONELINER$
 * Save the state of the mouse
 *
 * $SYNTAX$
 * MSaveState() --> aState
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * A new array of seven elements, for MRestState():
 *
 * | Element | Contents                                                |
 * |---------|---------------------------------------------------------|
 * | 1       | the row of the mouse, a number                          |
 * | 2       | the column of the mouse, a number                       |
 * | 3       | `.T.` when the pointer is shown, `.F.` when it is hidden |
 * | 4       | the top row of the region of MSetBounds(), a number     |
 * | 5       | the left column of the region, a number                 |
 * | 6       | the bottom row of the region, or NIL                    |
 * | 7       | the right column of the region, or NIL                  |
 *
 * $DESCRIPTION$
 * MSaveState() takes three things: the position of the mouse, the
 * visibility of the pointer and the region the mouse is held in.
 * MRestState() puts them back.
 *
 * The position is the one MRow() and MCol() give, held in the region of
 * MSetBounds(). The visibility is the one set with MShow(), MHide(),
 * MSetCursor() or MRestState(). The runtime keeps it itself, so it is the
 * same in every driver, also in GTANSI, which has no pointer to show or
 * hide. The program starts with `.T.`.
 *
 * The region is kept as it was set, not as it is on the screen now. A
 * bottom row or a right column on the edge of the screen is kept as NIL,
 * so the region follows the screen when its size changes. The top row and
 * the left column are always numbers. Without a region, at the start of
 * the program or after MSetBounds() with no arguments, elements 4 to 7
 * are 0, 0, NIL and NIL.
 *
 * $NOTES$
 * The array is not a string of bytes. Its elements can be read and
 * changed before the array is given to MRestState().
 *
 * MSaveState() does not save the presses of the buttons counted for
 * MState(), the double click time of MDblClk(), nor GtIsMouse(). The
 * region of MSetClip() is the same region as the one of MSetBounds(), so
 * MSaveState() saves it too, but not whether MSetClip() was given it in
 * rows and columns or in pixels.
 *
 * An argument given to MSaveState() is ignored.
 *
 * MSaveState() needs a screen driver. Without one it raises error 1901.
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
 * MRestState(), MState(), MSetPos(), MSetBounds(), MSetCursor(), GtIsMouse()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aSave := MSaveState()
   LOCAL aState

   s_Check( 'MSaveState() is an array        ', ValType( aSave ), "A" )
   s_Check( 'Seven elements                  ', Len( aSave ), 7 )
   s_Check( 'Row is a number                 ', ValType( aSave[ 1 ] ), "N" )
   s_Check( 'Column is a number              ', ValType( aSave[ 2 ] ), "N" )
   s_Check( 'Visibility is logical           ', ValType( aSave[ 3 ] ), "L" )
   s_Check( 'No region at start              ', s_Region( aSave ), "0,0,NIL,NIL" )

   MSetBounds( 1, 2, MaxRow() - 1, MaxCol() - 1 )
   aState := MSaveState()
   s_Check( 'Region of MSetBounds()          ', s_Region( aState ), s_Region( { 0, 0, .T., 1, 2, MaxRow() - 1, MaxCol() - 1 } ) )
   s_Check( 'Row held in the region          ', aState[ 1 ] >= 1 .AND. aState[ 1 ] <= MaxRow() - 1, .T. )
   s_Check( 'Column held in the region       ', aState[ 2 ] >= 2 .AND. aState[ 2 ] <= MaxCol() - 1, .T. )

   MSetBounds( 1, 2, MaxRow(), MaxCol() )
   s_Check( 'Edge of the screen is NIL       ', s_Region( MSaveState() ), "1,2,NIL,NIL" )

   MSetBounds()
   s_Check( 'MSetBounds() takes it away      ', s_Region( MSaveState() ), "0,0,NIL,NIL" )

   MHide()
   s_Check( 'Hidden pointer                  ', MSaveState()[ 3 ], .F. )
   MShow()
   s_Check( 'Shown pointer                   ', MSaveState()[ 3 ], .T. )

   s_Check( 'An argument is ignored          ', Len( MSaveState( "x" ) ), 7 )

   MRestState( aSave )
   aState := MSaveState()
   s_Check( 'Region restored                 ', s_Region( aState ), s_Region( aSave ) )
   s_Check( 'Visibility restored             ', aState[ 3 ], aSave[ 3 ] )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

/* Elements 4 to 7, the region, as text: "top,left,bottom,right" */
STATIC FUNCTION s_Region( aState )

   LOCAL cText := ""
   LOCAL nIndex

   FOR nIndex := 4 TO 7
      cText += IIF( nIndex > 4, ",", "" ) + IIF( aState[ nIndex ] == NIL, "NIL", LTrim( Str( aState[ nIndex ] ) ) )
   NEXT

RETURN cText
