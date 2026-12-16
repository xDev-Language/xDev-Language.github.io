/*
 * $DOC$
 * $NAME$
 * DispBoxExt()
 *
 * $ONELINER$
 * Display a box on the screen in 24-bit colors
 *
 * $SYNTAX$
 * DispBoxExt( nTop, nLeft, nBottom, nRight, [cnBox], nForeground, nBackground ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the upper left corner of the box, from 0.
 *
 * `nBottom`, `nRight`: the lower right corner of the box.
 *
 * `cnBox`: the frame. A string of up to 9 characters, or a number: 2
 * draws double lines, any other number single lines. Without it, or with
 * NIL, single lines.
 *
 * `nForeground`: the color of the frame characters as `0xRRGGBB`, from 0
 * to 0xFFFFFF.
 *
 * `nBackground`: the color behind the frame characters as `0xRRGGBB`,
 * from 0 to 0xFFFFFF.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DispBoxExt() works as DispBox(), but draws the box in two colors of 24
 * bits in place of a color string. The colors come after `cnBox`, so a
 * box without `cnBox` needs an empty place for it:
 * `DispBoxExt( 2, 2, 8, 30, , 0xFFFFFF, 0x2D5A88 )`.
 *
 * The frame works as in DispBox(): the characters of a frame string go
 * clockwise from the upper left corner, a 9th character fills the inside
 * of the box, a string of 1 to 7 characters gets its last character
 * repeated up to 8 characters and an empty string "" clears the whole
 * area of the box. The string is UTF-8 text. box.ch has the frame strings
 * B_SINGLE, B_DOUBLE, B_SINGLE_DOUBLE and B_DOUBLE_SINGLE.
 *
 * The cells of the frame, and of the inside when the frame string fills
 * it, take both colors. The cells inside a box of 8 frame characters keep
 * their characters and colors.
 *
 * Corners given in the other order are swapped. A box of one row is a
 * line of the top side character, a box of one column a line of the
 * right side character. The part of a box beyond the last row or the last
 * column of the screen is not drawn.
 *
 * After DispBoxExt() the cursor is in the first cell inside the box, at
 * the upper row + 1 and the left column + 1.
 *
 * The colors work for this call only: the colors of SetColor() and of
 * SetColorExt() are the same after it as before.
 *
 * DispBoxExt() always writes to the screen, also after SET DEVICE TO
 * PRINTER.
 *
 * $NOTES$
 * DispBoxExt() needs a screen driver that shows 24-bit colors: GTWVT,
 * GTXWC, GTSDL3, GTGLFW, and GTANSI when its output is a terminal.
 * Without one it raises error 1901, also when an argument is wrong.
 *
 * `nTop`, `nLeft`, `nBottom` or `nRight` that is not a number from 0 to
 * 65535 raises argument error 1102. So does `cnBox` that is not a string,
 * a number or NIL, and a color that is missing or is not a number from 0
 * to 0xFFFFFF. A color string in place of a color raises argument error
 * 1102 too.
 *
 * The example reads the colors of a cell from SaveScreen(): bytes 5 to 7
 * hold the foreground, bytes 9 to 11 the background, and byte 8 is 255
 * when the cell has no 24-bit colors.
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
 * box.ch
 *
 * $SEEALSO$
 * DispBox(), DispOutExt(), DispOutAtExt(), SetColorExt(), SaveScreen(), Shadow()
 *
 * $DOCEND$
 */

#include "box.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cScreen := SaveScreen()
   LOCAL nCursorRow := Row()
   LOCAL nCursorCol := Col()
   LOCAL cOldColor := SetColor( "W/N" )
   LOCAL aExtBefore := SetColorExt()
   LOCAL aExtAfter, xResult
   LOCAL lCursor, lCorner, lSide, nFore, nBack, lInside, lDouble, lNil
   LOCAL lFill, nFillBack, lSwapped, lSwapCursor, lLine

   Scroll()

   // B_SINGLE: the corners, the sides, the colors and the cursor
   xResult := DispBoxExt( 2, 2, 5, 12, B_SINGLE, 0xFFFFFF, 0x2D5A88 )
   lCursor := Row() == 3 .AND. Col() == 3
   lCorner := s_Char( 2, 2 ) == "┌" .AND. s_Char( 5, 12 ) == "┘"
   lSide := s_Char( 3, 2 ) == "│" .AND. s_Char( 2, 5 ) == "─"
   nFore := s_Rgb( 2, 2, 5 )
   nBack := s_Rgb( 2, 2, 9 )

   // 8 frame characters: the inside keeps its colors
   lInside := s_Char( 3, 3 ) == " " .AND. s_Plain( 3, 3 )

   // The number 2 draws double lines
   DispBoxExt( 2, 14, 5, 24, 2, 0x202020, 0xFFC864 )
   lDouble := s_Char( 2, 14 ) == "╔" .AND. s_Char( 5, 24 ) == "╝"

   // NIL draws single lines
   DispBoxExt( 2, 26, 5, 36, NIL, 0x202020, 0xFFC864 )
   lNil := s_Char( 2, 26 ) == "┌" .AND. s_Char( 5, 36 ) == "┘"

   // A 9th character fills the inside in the same colors
   DispBoxExt( 7, 2, 10, 12, B_DOUBLE + ".", 0xFFFFFF, 0x2E8B57 )
   lFill := s_Char( 8, 3 ) == "."
   nFillBack := s_Rgb( 8, 3, 9 )

   // Swapped corners draw the same box
   DispBoxExt( 10, 24, 7, 14, 2, 0xFFFFFF, 0x2E8B57 )
   lSwapCursor := Row() == 8 .AND. Col() == 15
   lSwapped := s_Char( 7, 14 ) == "╔" .AND. s_Char( 10, 24 ) == "╝"

   // A box of one row is a line
   DispBoxExt( 12, 2, 12, 36, B_DOUBLE, 0xFFC864, 0x000000 )
   lLine := s_Char( 12, 2 ) == "═" .AND. s_Char( 12, 36 ) == "═"

   aExtAfter := SetColorExt()

   Inkey( 3 )
   Scroll()
   SetPos( 0, 0 )

   s_Check( 'DispBoxExt() gives NIL               ', xResult, NIL )
   s_Check( 'The cursor is inside the box         ', lCursor, .T. )
   s_Check( 'The corners of B_SINGLE              ', lCorner, .T. )
   s_Check( 'The sides of B_SINGLE                ', lSide, .T. )
   s_Check( 'The foreground 0xFFFFFF              ', nFore, 0xFFFFFF )
   s_Check( 'The background 0x2D5A88              ', nBack, 0x2D5A88 )
   s_Check( 'The inside does not change           ', lInside, .T. )
   s_Check( '2 draws double lines                 ', lDouble, .T. )
   s_Check( 'NIL draws single lines               ', lNil, .T. )
   s_Check( 'The 9th character fills the inside   ', lFill, .T. )
   s_Check( 'The inside has the background        ', nFillBack, 0x2E8B57 )
   s_Check( 'Swapped corners: the same box        ', lSwapped, .T. )
   s_Check( 'Swapped corners: the cursor          ', lSwapCursor, .T. )
   s_Check( 'One row: a line of the top side      ', lLine, .T. )
   s_Check( 'SetColor() is the same               ', SetColor(), "W/N" )
   s_Check( 'SetColorExt() foreground the same    ', aExtAfter[ 1 ], aExtBefore[ 1 ] )
   s_Check( 'SetColorExt() background the same    ', aExtAfter[ 2 ], aExtBefore[ 2 ] )

   s_Check( 'Without colors: error 1102           ', s_ErrorCode( {|| DispBoxExt( 0, 0, 1, 1 ) } ), 1102 )
   s_Check( 'Without background: error 1102       ', s_ErrorCode( {|| DispBoxExt( 0, 0, 1, 1, 1, 0 ) } ), 1102 )
   s_Check( 'Color string: error 1102             ', s_ErrorCode( {|| DispBoxExt( 0, 0, 1, 1, 1, "W/B", 0 ) } ), 1102 )
   s_Check( 'Color above 0xFFFFFF: error 1102     ', s_ErrorCode( {|| DispBoxExt( 0, 0, 1, 1, 1, 0, 0x1000000 ) } ), 1102 )
   s_Check( 'Negative nTop: error 1102            ', s_ErrorCode( {|| DispBoxExt( -1, 0, 1, 1, 1, 0, 0 ) } ), 1102 )
   s_Check( 'Logical cnBox: error 1102            ', s_ErrorCode( {|| DispBoxExt( 0, 0, 1, 1, .T., 0, 0 ) } ), 1102 )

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

// A 24-bit color of one screen cell: byte 5 is the foreground, byte 9 the background
STATIC FUNCTION s_Rgb( nRow, nCol, nByte )

   LOCAL cCell := SaveScreen( nRow, nCol, nRow, nCol )

RETURN BAsc( BSubStr( cCell, nByte, 1 ) ) + BAsc( BSubStr( cCell, nByte + 1, 1 ) ) * 256 + BAsc( BSubStr( cCell, nByte + 2, 1 ) ) * 65536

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
