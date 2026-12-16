/*
 * $DOC$
 * $NAME$
 * DispBox()
 *
 * $ONELINER$
 * Display a box on the screen
 *
 * $SYNTAX$
 * DispBox( nTop, nLeft, nBottom, nRight, [cnBox], [cColor] ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the upper left corner of the box, from 0.
 *
 * `nBottom`, `nRight`: the lower right corner of the box.
 *
 * `cnBox`: the frame. A string of up to 9 characters, or a number: 2
 * draws double lines, any other number single lines. Without it single
 * lines.
 *
 * `cColor`: the color string for this call. Without it the box has the
 * current color of SetColor().
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DispBox() draws a frame from `nTop`, `nLeft` to `nBottom`, `nRight`.
 *
 * The characters of a frame string go clockwise from the upper left
 * corner: the upper left corner, the top side, the upper right corner,
 * the right side, the lower right corner, the bottom side, the lower left
 * corner and the left side. A 9th character fills the inside of the box.
 * With 8 characters the inside does not change. Characters after the 9th
 * are not used.
 *
 * The string is UTF-8 text: every character, also a box drawing
 * character such as "┌", counts as one. A character above U+FFFF shows
 * as U+FFFD.
 *
 * A string of 1 to 7 characters gets its last character repeated up to 8
 * characters, the inside does not change. An empty string "" draws the
 * frame and the inside with spaces: it clears the whole area of the box.
 *
 * box.ch has frame strings of 8 characters:
 *
 * B_SINGLE         "┌─┐│┘─└│"
 * B_DOUBLE         "╔═╗║╝═╚║"
 * B_SINGLE_DOUBLE  "╓─╖║╜─╙║"
 * B_DOUBLE_SINGLE  "╒═╕│╛═╘│"
 *
 * The number 1 draws the same box as B_SINGLE, the number 2 the same box
 * as B_DOUBLE. To clear the inside too, add a space: B_SINGLE + " ".
 *
 * Corners given in the other order are swapped: `nTop` larger than
 * `nBottom` or `nLeft` larger than `nRight` draws the same box. A box of
 * one row is a line of the top side character. A box of one column is a
 * line of the right side character. The part of a box beyond the last row
 * or the last column of the screen is not drawn.
 *
 * After DispBox() the cursor is in the first cell inside the box, at
 * the upper row + 1 and the left column + 1. This holds also for swapped
 * corners and for a box of one row or one column.
 *
 * `cColor` works for this call only: the colors of SetColor() are the
 * same after it as before.
 *
 * DispBox() always writes to the screen, also after SET DEVICE TO
 * PRINTER. In a WOpen() window the coordinates are relative to the
 * window.
 *
 * The commands @ ... BOX and @ ... TO [DOUBLE] of std.ch call DispBox().
 *
 * $NOTES$
 * DispBox() needs a screen driver. Without one it raises error 1901,
 * also when an argument is wrong.
 *
 * `nTop`, `nLeft`, `nBottom` or `nRight` that is not a number from 0 to
 * 65535 raises argument error 1102. So does `cnBox` that is not a string
 * or a number, and `cColor` that is not a string. NIL counts as an
 * omitted `cnBox` or `cColor`.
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
 * DispOutAt(), DispBoxExt(), Shadow(), SetColor(), ScreenAttr(), SaveScreen(), RestScreen(), DispBegin(), Scroll()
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
   LOCAL cOldColor := SetColor( "W/B" )
   LOCAL lCorner, lSide, lCursor, lColor, lOne, lTwo, lFill, lShort, lInside
   LOCAL lEmpty, lSwapped, lSwapCursor, lLine, lBoxColor, lSetColor, cBefore, xResult

   Scroll()

   // B_SINGLE: the corners, the sides, the cursor and the color
   DispBox( 2, 2, 5, 12, B_SINGLE )
   lCursor := Row() == 3 .AND. Col() == 3
   lCorner := s_Char( 2, 2 ) == "┌" .AND. s_Char( 5, 12 ) == "┘"
   lSide := s_Char( 3, 2 ) == "│" .AND. s_Char( 2, 5 ) == "─"
   lColor := ScreenAttr( 2, 2 ) == ColorToN( "W/B" )

   // The numbers 1 and 2 draw the boxes of B_SINGLE and B_DOUBLE
   DispBox( 2, 14, 5, 24, 1 )
   lOne := SaveScreen( 2, 2, 5, 12 ) == SaveScreen( 2, 14, 5, 24 )
   DispBox( 2, 26, 5, 36, B_DOUBLE )
   DispBox( 2, 38, 5, 48, 2 )
   lTwo := SaveScreen( 2, 26, 5, 36 ) == SaveScreen( 2, 38, 5, 48 )

   // A 9th character fills the inside
   DispBox( 7, 2, 10, 12, B_SINGLE + "." )
   lFill := s_Char( 8, 3 ) == "."

   // A short string repeats its last character
   DispBox( 7, 14, 10, 24, "+-" )
   lShort := s_Char( 7, 14 ) == "+" .AND. s_Char( 10, 24 ) == "-"
   lInside := s_Char( 8, 15 ) == " "

   // "" clears the whole area
   DispBox( 7, 26, 10, 36, "XXXXXXXXX" )
   DispBox( 7, 26, 10, 36, "" )
   lEmpty := s_Char( 7, 26 ) == " " .AND. s_Char( 8, 27 ) == " "

   // Swapped corners draw the same box
   DispBox( 10, 48, 7, 38, 2 )
   lSwapCursor := Row() == 8 .AND. Col() == 39
   lSwapped := s_Char( 7, 38 ) == "╔" .AND. s_Char( 10, 48 ) == "╝"

   // A box of one row is a line
   DispBox( 12, 2, 12, 24, B_DOUBLE )
   lLine := s_Char( 12, 2 ) == "═" .AND. s_Char( 12, 24 ) == "═"

   // cColor for this call only
   cBefore := SetColor()
   DispBox( 14, 2, 17, 24, 2, "GR+/R" )
   lBoxColor := ScreenAttr( 14, 2 ) == ColorToN( "GR+/R" )
   lSetColor := SetColor() == cBefore

   xResult := DispBox( 14, 26, 17, 48 )

   Inkey( 3 )
   Scroll()
   SetPos( 0, 0 )

   s_Check( 'The cursor is inside the box         ', lCursor, .T. )
   s_Check( 'The corners of B_SINGLE              ', lCorner, .T. )
   s_Check( 'The sides of B_SINGLE                ', lSide, .T. )
   s_Check( 'Without cColor: SetColor()           ', lColor, .T. )
   s_Check( '1 draws the box of B_SINGLE          ', lOne, .T. )
   s_Check( '2 draws the box of B_DOUBLE          ', lTwo, .T. )
   s_Check( 'The 9th character fills the inside   ', lFill, .T. )
   s_Check( '"+-" repeats "-"                     ', lShort, .T. )
   s_Check( 'The inside does not change           ', lInside, .T. )
   s_Check( '"" clears the area                   ', lEmpty, .T. )
   s_Check( 'Swapped corners: the same box        ', lSwapped, .T. )
   s_Check( 'Swapped corners: the cursor          ', lSwapCursor, .T. )
   s_Check( 'One row: a line of the top side      ', lLine, .T. )
   s_Check( 'cColor "GR+/R"                       ', lBoxColor, .T. )
   s_Check( 'SetColor() is the same               ', lSetColor, .T. )
   s_Check( 'DispBox() gives NIL                  ', xResult, NIL )

   s_Check( 'String nTop: error 1102              ', s_ErrorCode( {|| DispBox( "1", 0, 1, 1 ) } ), 1102 )
   s_Check( 'Negative nTop: error 1102            ', s_ErrorCode( {|| DispBox( -1, 0, 1, 1 ) } ), 1102 )
   s_Check( 'Without nRight: error 1102           ', s_ErrorCode( {|| DispBox( 0, 0, 1 ) } ), 1102 )
   s_Check( 'Logical cnBox: error 1102            ', s_ErrorCode( {|| DispBox( 0, 0, 1, 1, .T. ) } ), 1102 )
   s_Check( 'Number cColor: error 1102            ', s_ErrorCode( {|| DispBox( 0, 0, 1, 1, 1, 15 ) } ), 1102 )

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
