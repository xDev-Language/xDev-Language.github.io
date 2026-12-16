/*
 * $DOC$
 * $NAME$
 * MRestState()
 *
 * $ONELINER$
 * Restore a state of the mouse saved by MSaveState()
 *
 * $SYNTAX$
 * MRestState( aState ) --> NIL
 *
 * $ARGUMENTS$
 * `aState`: an array of at least seven elements, as MSaveState() returns
 * it: `{ nRow, nCol, lVisible, nTop, nLeft, nBottom, nRight }`.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * MRestState() puts the state back in this order:
 *
 * 1. The region the mouse is held in, as MSetBounds() sets it, from
 *    elements 4 to 7.
 * 2. The visibility of the pointer, as MShow() or MHide() set it, from
 *    element 3.
 * 3. The position of the mouse, as MSetPos() sets it, from elements 1
 *    and 2. The position is held in the region just restored.
 *
 * The elements are read like this:
 *
 * - Elements 1 and 2 that are not numbers are 0. Decimals are cut off.
 * - Element 3 that is not a logical value is `.F.` and hides the pointer.
 * - Elements 4 to 7 that are not numbers are the edge of the screen.
 *   Decimals are cut off, values off the screen are moved onto its edge
 *   and a top below the bottom or a left past the right are swapped.
 *   A bottom row or a right column that lands on the edge of the screen
 *   is kept as NIL, so the region follows the size of the screen.
 * - Elements after the seventh are ignored.
 *
 * The array may come from MSaveState() or be made by the program.
 *
 * The drivers:
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW move the pointer of the system to the
 *   middle of the cell and show or hide it over the window.
 * - GTANSI has no pointer to move or hide. It keeps the position as the
 *   position of the mouse until the terminal reports a new one, and the
 *   visibility is only kept for MSaveState() and MState().
 *
 * $NOTES$
 * `aState` that is missing, not an array or an array of fewer than seven
 * elements raises argument error 1102 and changes nothing.
 *
 * MRestState() needs a screen driver. Without one it raises error 1901,
 * also when `aState` is wrong.
 *
 * MRestState() does not touch the presses of the buttons counted for
 * MState(), the double click time of MDblClk(), nor GtIsMouse().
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
 * MSaveState(), MState(), MSetPos(), MSetBounds(), MSetCursor(), GtIsMouse()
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

   s_Check( 'MRestState() gives NIL          ', MRestState( { 0, 0, .T., 2, 3, MaxRow() - 1, MaxCol() - 1 } ), NIL )
   aState := MSaveState()
   s_Check( 'Region set                      ', s_Region( aState ), s_Region( { 0, 0, .T., 2, 3, MaxRow() - 1, MaxCol() - 1 } ) )
   s_Check( 'Pointer shown                   ', aState[ 3 ], .T. )
   s_Check( 'Row held in the region          ', MRow() >= 2 .AND. MRow() <= MaxRow() - 1, .T. )
   s_Check( 'Column held in the region       ', MCol() >= 3 .AND. MCol() <= MaxCol() - 1, .T. )

   MRestState( { 1, 1, .F., 5, 6, 2, 3 } )
   aState := MSaveState()
   s_Check( 'Edges put in order              ', s_Region( aState ), "2,3,5,6" )
   s_Check( 'Pointer hidden                  ', aState[ 3 ], .F. )

   MRestState( { 0, 0, .T., -3, -3, 10000, 10000 } )
   s_Check( 'Edges held on the screen        ', s_Region( MSaveState() ), "0,0,NIL,NIL" )

   MRestState( { 0, 0, .T., 2.9, 3.9, NIL, "x" } )
   s_Check( 'Decimals cut, NIL and text edge ', s_Region( MSaveState() ), "2,3,NIL,NIL" )

   MRestState( { NIL, NIL, NIL, NIL, NIL, NIL, NIL } )
   aState := MSaveState()
   s_Check( 'All NIL: no region              ', s_Region( aState ), "0,0,NIL,NIL" )
   s_Check( 'Not logical: pointer hidden     ', aState[ 3 ], .F. )

   MRestState( { 0, 0, .T., 1, 1, MaxRow(), MaxCol(), "more" } )
   s_Check( 'More elements are ignored       ', s_Region( MSaveState() ), "1,1,NIL,NIL" )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| MRestState() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| MRestState( NIL ) } ), 1102 )
   s_Check( 'Text: error 1102                ', s_ErrorCode( {|| MRestState( "abc" ) } ), 1102 )
   s_Check( 'Empty array: error 1102         ', s_ErrorCode( {|| MRestState( {} ) } ), 1102 )
   s_Check( 'Six elements: error 1102        ', s_ErrorCode( {|| MRestState( { 0, 0, .F., 2, 2, 3 } ) } ), 1102 )
   s_Check( 'An error keeps the region       ', s_Region( MSaveState() ), "1,1,NIL,NIL" )
   s_Check( 'An error keeps the pointer      ', MSaveState()[ 3 ], .T. )

   MRestState( aSave )
   aState := MSaveState()
   s_Check( 'Region restored                 ', s_Region( aState ), s_Region( aSave ) )
   s_Check( 'Visibility restored             ', aState[ 3 ], aSave[ 3 ] )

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

/* Elements 4 to 7, the region, as text: "top,left,bottom,right" */
STATIC FUNCTION s_Region( aState )

   LOCAL cText := ""
   LOCAL nIndex

   FOR nIndex := 4 TO 7
      cText += IIF( nIndex > 4, ",", "" ) + IIF( aState[ nIndex ] == NIL, "NIL", LTrim( Str( aState[ nIndex ] ) ) )
   NEXT

RETURN cText
