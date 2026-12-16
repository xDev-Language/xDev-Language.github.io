/*
 * $DOC$
 * $NAME$
 * Shadow()
 *
 * $ONELINER$
 * Display a shadow on the right of and below an area of the screen
 *
 * $SYNTAX$
 * Shadow( nTop, nLeft, nBottom, nRight, [nAttr] ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the upper left corner of the area, for example of a
 * box.
 *
 * `nBottom`, `nRight`: the lower right corner of the area.
 *
 * `nAttr`: the color attribute of the shadow, a number from 0 to 255 as
 * ColorToN() returns it. Without it, or with NIL, 7, the number of "W/N".
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * Shadow() gives the color `nAttr` to the cells next to the area, so that
 * the area looks lifted from the screen. The shadow is moved by one row
 * down and two columns to the right:
 *
 * - two columns on the right of the area, `nRight` + 1 and `nRight` + 2,
 *   from row `nTop` + 1 to row `nBottom` + 1,
 * - one row below the area, `nBottom` + 1, from column `nLeft` + 2 to
 *   column `nRight` + 2.
 *
 * The cells of the shadow keep their characters. Only the color changes.
 * A cell in 24-bit colors loses them and takes the color `nAttr` too.
 * The cells of the area itself do not change.
 *
 * The cells of the shadow that are outside the screen are left out, so a
 * box at the right edge or at the bottom of the screen gets only the part
 * of the shadow that fits. A coordinate may be negative.
 *
 * Shadow() does not swap corners given in the other order.
 *
 * Shadow() does not move the cursor and always writes to the screen, also
 * after SET DEVICE TO PRINTER.
 *
 * $NOTES$
 * Shadow() needs a screen driver. Without one it raises error 1901, also
 * when an argument is wrong.
 *
 * `nTop`, `nLeft`, `nBottom` or `nRight` that is missing, is not a
 * number, or is outside -65535 to 65535 raises argument error 1102.
 * `nAttr` that is given and is not NIL or a number from 0 to 255 raises
 * argument error 1102. A color string such as "N+/N" is not accepted:
 * ColorToN() makes the number of it.
 *
 * The example deliberately calls the function with invalid arguments.
 * These calls must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues. A missing or different error fails
 * the check labelled 'error 1102'.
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
 * DispBox(), DispBoxExt(), ColorToN(), ScreenAttr(), ClrArea(), ColorWin(), SaveScreen(), RestScreen()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cScreen := SaveScreen()
   LOCAL nCursorRow := Row()
   LOCAL nCursorCol := Col()
   LOCAL cOldColor := SetColor( "W+/B" )
   LOCAL nBox := ColorToN( "W+/B" )
   LOCAL nDark := ColorToN( "N+/N" )
   LOCAL xResult, lCursor, nRight1, nRight2, nBelow1, nBelow2
   LOCAL nNoTop, nNoLeft, nNoFar, nInside, lChar, nOwn, lRgb, nEdge, nEdgeAttr

   // A screen full of dots in the color "W+/B"
   Scroll()
   DispBox( 0, 0, MaxRow(), MaxCol(), Replicate( ".", 9 ) )

   // A box from 2, 4 to 6, 20 with the default shadow
   DispBox( 2, 4, 6, 20, 2, "GR+/R" )
   SetPos( 0, 0 )
   xResult := Shadow( 2, 4, 6, 20 )
   lCursor := Row() == 0 .AND. Col() == 0

   // The two columns on the right, from row 3 to row 7
   nRight1 := ScreenAttr( 3, 21 )
   nRight2 := ScreenAttr( 7, 22 )

   // The row below, from column 6 to column 22
   nBelow1 := ScreenAttr( 7, 6 )
   nBelow2 := ScreenAttr( 7, 22 )

   // Cells that are not in the shadow
   nNoTop := ScreenAttr( 2, 21 )
   nNoLeft := ScreenAttr( 7, 5 )
   nNoFar := ScreenAttr( 4, 23 )
   nInside := ScreenAttr( 6, 20 )

   // The characters stay
   lChar := s_Char( 4, 21 ) == "." .AND. s_Char( 7, 10 ) == "."

   // A shadow in its own color
   DispBox( 10, 4, 14, 20, 1, "W+/G" )
   Shadow( 10, 4, 14, 20, nDark )
   nOwn := ScreenAttr( 12, 22 )

   // A cell in 24-bit colors takes the color of the shadow
   DispOutAtExt( 12, 41, "*", 0xFFFFFF, 0x2E8B57 )
   DispBox( 10, 26, 14, 40, 1, "W+/G" )
   Shadow( 10, 26, 14, 40, nDark )
   lRgb := ScreenAttr( 12, 41 ) == nDark .AND. s_Plain( 12, 41 ) .AND. s_Char( 12, 41 ) == "*"

   // At the bottom of the screen only the part that fits: the row below is left out
   DispBox( MaxRow() - 4, 50, MaxRow(), 60, 1, "W+/G" )
   nEdge := s_ErrorCode( {|| Shadow( MaxRow() - 4, 50, MaxRow(), 60 ) } )
   nEdgeAttr := ScreenAttr( MaxRow(), 62 )

   Inkey( 3 )
   SetColor( "W/N" )
   Scroll()
   SetPos( 0, 0 )

   s_Check( 'Shadow() gives NIL                   ', xResult, NIL )
   s_Check( 'The cursor does not move             ', lCursor, .T. )
   s_Check( 'Right of the box: 7                  ', nRight1, 7 )
   s_Check( 'Lower right corner: 7                ', nRight2, 7 )
   s_Check( 'Below the box: 7                     ', nBelow1, 7 )
   s_Check( 'Below the box, last cell: 7          ', nBelow2, 7 )
   s_Check( 'Row nTop: no shadow                  ', nNoTop, nBox )
   s_Check( 'Column nLeft + 1: no shadow          ', nNoLeft, nBox )
   s_Check( 'Column nRight + 3: no shadow         ', nNoFar, nBox )
   s_Check( 'The box keeps its color              ', nInside, ColorToN( "GR+/R" ) )
   s_Check( 'The characters stay                  ', lChar, .T. )
   s_Check( 'nAttr "N+/N"                         ', nOwn, nDark )
   s_Check( 'A 24-bit cell takes nAttr            ', lRgb, .T. )
   s_Check( 'At the bottom: no error              ', nEdge, 0 )
   s_Check( 'At the bottom: the right side is 7   ', nEdgeAttr, 7 )

   s_Check( 'Without nRight: error 1102           ', s_ErrorCode( {|| Shadow( 0, 0, 1 ) } ), 1102 )
   s_Check( 'String nTop: error 1102              ', s_ErrorCode( {|| Shadow( "1", 0, 1, 1 ) } ), 1102 )
   s_Check( 'nTop 70000: error 1102               ', s_ErrorCode( {|| Shadow( 70000, 0, 1, 1 ) } ), 1102 )
   s_Check( 'nAttr 256: error 1102                ', s_ErrorCode( {|| Shadow( 0, 0, 1, 1, 256 ) } ), 1102 )
   s_Check( 'Negative nAttr: error 1102           ', s_ErrorCode( {|| Shadow( 0, 0, 1, 1, -1 ) } ), 1102 )
   s_Check( 'Color string: error 1102             ', s_ErrorCode( {|| Shadow( 0, 0, 1, 1, "N+/N" ) } ), 1102 )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

   SetColor( cOldColor )
   RestScreen( 0, 0, MaxRow(), MaxCol(), cScreen )
   SetPos( nCursorRow, nCursorCol )

RETURN

// The character of one screen cell, from the first two bytes of SaveScreen()
STATIC FUNCTION s_Char( nRow, nCol )

   LOCAL cCell := SaveScreen( nRow, nCol, nRow, nCol )

RETURN Chr( BAsc( cCell ) + BAsc( BSubStr( cCell, 2, 1 ) ) * 256 )

// .T. when the cell has no 24-bit colors: byte 8 of SaveScreen() is 255
STATIC FUNCTION s_Plain( nRow, nCol )

   LOCAL cCell := SaveScreen( nRow, nCol, nRow, nCol )

RETURN BAsc( BSubStr( cCell, 8, 1 ) ) == 255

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
