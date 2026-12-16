/*
 * $DOC$
 * $NAME$
 * SaveScreen()
 *
 * $ONELINER$
 * Save an area of the screen in a string
 *
 * $SYNTAX$
 * SaveScreen( [nTop], [nLeft], [nBottom], [nRight] ) --> cScreen
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the upper left corner of the area, from 0. Without
 * them 0 and 0.
 *
 * `nBottom`, `nRight`: the lower right corner of the area. Without them
 * the last row and the last column of the screen.
 *
 * $RETURNS$
 * A string with the cells of the area, for RestScreen().
 *
 * $DESCRIPTION$
 * SaveScreen() copies the cells of the area into a string: row by row,
 * from the upper left corner, 12 bytes for each cell. The string keeps
 * the characters and the colors of the cells. RestScreen() puts them back
 * on the screen.
 *
 * The 12 bytes of a cell are:
 *
 * - bytes 1 and 2: the code of the character, from 0 to 65535, low byte
 *   first,
 * - byte 3: the color attribute, the number that ScreenAttr() returns,
 * - byte 4: the frame flag, 1 for the cells that DispBox() draws, 0 for
 *   text,
 * - bytes 5 to 8: the 24-bit foreground color 0xRRGGBB, low byte first,
 *   or four bytes 255 when the cell has only the color attribute,
 * - bytes 9 to 12: the 24-bit background color in the same form.
 *
 * The string has ( nBottom - nTop + 1 ) * ( nRight - nLeft + 1 ) * 12
 * bytes. It is binary data, not UTF-8 text: BLen() gives its size,
 * Len() does not. A character in a cell is a code, not UTF-8 bytes.
 *
 * A corner outside the screen is moved to its edge: a negative number
 * becomes 0, a number beyond the last row or column becomes the last
 * one. When `nTop` is larger than `nBottom`, or `nLeft` larger than
 * `nRight`, the two are swapped. The area always has at least one cell.
 *
 * In a WOpen() window the coordinates are relative to the window, and
 * SaveScreen() without arguments saves the whole window. The string has
 * the cells of that window only, not of the windows under or over it.
 *
 * Between DispBegin() and DispEnd() SaveScreen() returns the cells of
 * the held output, which the screen does not show yet.
 *
 * SaveScreen() does not move the cursor. The command SAVE SCREEN TO of
 * std.ch calls SaveScreen( 0, 0, MaxRow(), MaxCol() ).
 *
 * $NOTES$
 * SaveScreen() needs a screen driver. Without one it raises error 1901,
 * also when an argument is wrong.
 *
 * An argument that is not a number raises argument error 1102. NIL
 * counts as an omitted argument.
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
 * RestScreen(), ScreenAttr(), DispBox(), DispBegin(), BLen(), WOpen(), MaxRow(), MaxCol()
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
   LOCAL nWhole, nTen, cCell, nChar, nColor, nFlag, cRgb, nBoxFlag
   LOCAL lSwapped, lBeyond, lNegative, lCursor, nWindow, nWindowSize, lWindowCell

   Scroll()

   nWhole := BLen( SaveScreen() )
   nTen := BLen( SaveScreen( 2, 0, 2, 9 ) )

   // The bytes of one cell
   DispOutAt( 2, 0, "€", "GR+/R" )
   cCell := SaveScreen( 2, 0, 2, 0 )
   nChar := BAsc( cCell ) + BAsc( BSubStr( cCell, 2, 1 ) ) * 256
   nColor := BAsc( BSubStr( cCell, 3, 1 ) )
   nFlag := BAsc( BSubStr( cCell, 4, 1 ) )
   cRgb := BSubStr( cCell, 5, 8 )

   // A frame cell of DispBox()
   DispBox( 4, 0, 6, 9 )
   nBoxFlag := BAsc( BSubStr( SaveScreen( 4, 0, 4, 0 ), 4, 1 ) )

   // Corners in the other order and outside the screen
   SetPos( 20, 10 )
   lSwapped := SaveScreen( 2, 9, 2, 0 ) == SaveScreen( 2, 0, 2, 9 )
   lBeyond := SaveScreen( 2, 0, 2, MaxCol() + 10 ) == SaveScreen( 2, 0, 2, MaxCol() )
   lNegative := SaveScreen( -5, 0, 0, 0 ) == SaveScreen( 0, 0, 0, 0 )
   lCursor := Row() == 20 .AND. Col() == 10

   // In a window: 5 rows and 21 columns
   nWindow := WOpen( 10, 40, 14, 60, .T. )
   nWindowSize := BLen( SaveScreen() )
   DispOutAt( 0, 0, "W" )
   lWindowCell := BAsc( SaveScreen( 0, 0, 0, 0 ) ) == Asc( "W" )
   WClose()

   Scroll()
   SetPos( 0, 0 )

   s_Check( 'The whole screen: 12 bytes a cell    ', nWhole, ( MaxRow() + 1 ) * ( MaxCol() + 1 ) * 12 )
   s_Check( 'Ten cells: 120 bytes                 ', nTen, 120 )
   s_Check( 'Bytes 1 and 2: the character         ', nChar, Asc( "€" ) )
   s_Check( 'Byte 3: the color attribute          ', nColor, ColorToN( "GR+/R" ) )
   s_Check( 'Byte 4: 0 for text                   ', nFlag, 0 )
   s_Check( 'Byte 4: 1 for a frame of DispBox()   ', nBoxFlag, 1 )
   s_Check( 'Bytes 5 to 12: no 24-bit colors      ', cRgb, Replicate( BChr( 255 ), 8 ) )
   s_Check( 'Swapped corners                      ', lSwapped, .T. )
   s_Check( 'nRight beyond the screen             ', lBeyond, .T. )
   s_Check( 'Negative nTop                        ', lNegative, .T. )
   s_Check( 'The cursor did not move              ', lCursor, .T. )
   s_Check( 'WOpen() returned window 1            ', nWindow, 1 )
   s_Check( 'The whole window: 5 * 21 cells       ', nWindowSize, 5 * 21 * 12 )
   s_Check( 'Window coordinates                   ', lWindowCell, .T. )

   s_Check( 'String nTop: error 1102              ', s_ErrorCode( {|| SaveScreen( "1" ) } ), 1102 )
   s_Check( 'Logical nBottom: error 1102          ', s_ErrorCode( {|| SaveScreen( 0, 0, .T. ) } ), 1102 )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

   RestScreen( 0, 0, MaxRow(), MaxCol(), cScreen )
   SetPos( nCursorRow, nCursorCol )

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
