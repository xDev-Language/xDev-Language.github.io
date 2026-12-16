/*
 * $DOC$
 * $NAME$
 * Scroll()
 *
 * $ONELINER$
 * Scroll an area of the screen up or down, left or right, or clear it
 *
 * $SYNTAX$
 * Scroll( [nTop], [nLeft], [nBottom], [nRight], [nVert], [nHoriz],
 *         [xColor], [xChar] ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the upper left corner of the area, from 0. Without
 * them 0 and 0.
 *
 * `nBottom`, `nRight`: the lower right corner of the area. Without them
 * the last row and the last column of the screen.
 *
 * `nVert`: the number of rows to scroll. A positive number moves the
 * text up, a negative number moves it down. Without it 0.
 *
 * `nHoriz`: the number of columns to scroll. A positive number moves the
 * text left, a negative number moves it right. Without it 0.
 *
 * `xColor`: the color of the cells that come in. A color string, of
 * which the first color counts, or a color attribute from 0 to 255.
 * Without it, or with -1, the current color of SetColor().
 *
 * `xChar`: the character of the cells that come in. A string, of which
 * the first character counts, or a code from 0 to 65535. Without it, with
 * "" or with -1, a space.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * Scroll() moves the text inside the area by `nVert` rows and `nHoriz`
 * columns. Text that leaves the area is lost. The rows and columns that
 * come in on the other side get `xChar` in the color `xColor`. The
 * screen outside the area does not change.
 *
 * With `nVert` and `nHoriz` both 0 or omitted, Scroll() clears the whole
 * area. Scroll() without arguments clears the whole screen. A shift as
 * large as the area, or larger, clears the area too.
 *
 * With both `nVert` and `nHoriz` the text moves on a slant, up or down
 * and left or right at the same time.
 *
 * A corner outside the screen is moved to its edge: a negative number
 * becomes 0, a number beyond the last row or column becomes the last
 * one. When `nTop` is larger than `nBottom`, or `nLeft` larger than
 * `nRight`, Scroll() changes nothing.
 *
 * Without `xColor` the cells get the color that is current for the
 * output, the standard color of SetColor() unless ColorSelect() chose
 * another one, and the 24-bit colors of SetColorExt() when they are set.
 * `xColor` works for this call only: SetColor() is the same after it.
 *
 * Scroll() does not move the cursor. Row() and Col() are the same after
 * it, also after a whole screen is cleared.
 *
 * Scroll() always writes to the screen, also after SET DEVICE TO
 * PRINTER.
 *
 * The commands @ ... CLEAR and @ ... CLEAR TO of std.ch call Scroll()
 * and then SetPos(). `@ nRow, nCol` clears the row from `nCol` to its
 * end with Scroll( nRow, nCol, nRow ).
 *
 * $NOTES$
 * Scroll() needs a screen driver. Without one it raises error 1901, also
 * when an argument is wrong.
 *
 * An argument of another type raises argument error 1102: the first six
 * must be numbers, `xColor` and `xChar` a string or a number. A number
 * `xColor` outside -1 to 255 or a number `xChar` outside -1 to 65535 also
 * raises error 1102. NIL counts as an omitted argument.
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
 * DispOutAt(), SetColor(), ColorSelect(), ScreenAttr(), ClearWin(), MaxRow(), MaxCol()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cOldColor := SetColor( "W/B" )
   LOCAL cRow2, cRow3, cRow4, cLeft, cBefore
   LOCAL lUp2, lUp3, lDown3, lDown4, lLost, lLeft, lCursor, lNothing
   LOCAL nAttrString, nAttrNumber, nAttrDefault, lChar

   Scroll()

   // Three rows of text
   DispOutAt( 2, 0, "AAAAAAAAAA" )
   DispOutAt( 3, 0, "BBBBBBBBBB" )
   DispOutAt( 4, 0, "CCCCCCCCCC" )
   cRow2 := SaveScreen( 2, 0, 2, 9 )
   cRow3 := SaveScreen( 3, 0, 3, 9 )
   cRow4 := SaveScreen( 4, 0, 4, 9 )

   // One row up: row 2 gets row 3, row 3 gets row 4
   SetPos( 20, 10 )
   Scroll( 2, 0, 4, 9, 1 )
   lUp2 := SaveScreen( 2, 0, 2, 9 ) == cRow3
   lUp3 := SaveScreen( 3, 0, 3, 9 ) == cRow4
   lCursor := Row() == 20 .AND. Col() == 10

   // One row down again: the B row and the C row go back, the A row is lost
   Scroll( 2, 0, 4, 9, -1 )
   lDown3 := SaveScreen( 3, 0, 3, 9 ) == cRow3
   lDown4 := SaveScreen( 4, 0, 4, 9 ) == cRow4
   lLost := !( SaveScreen( 2, 0, 2, 9 ) == cRow2 )

   // Three columns left
   DispOutAt( 6, 0, "0123456789" )
   cLeft := SaveScreen( 6, 3, 6, 9 )
   Scroll( 6, 0, 6, 9, 0, 3 )
   lLeft := SaveScreen( 6, 0, 6, 6 ) == cLeft

   // nTop larger than nBottom: nothing changes
   cBefore := SaveScreen( 2, 0, 4, 9 )
   Scroll( 4, 0, 2, 9 )
   lNothing := SaveScreen( 2, 0, 4, 9 ) == cBefore

   // The color of the cells that come in
   Scroll( 8, 0, 8, 9, 0, 0, "GR+/R" )
   nAttrString := ScreenAttr( 8, 0 )
   Scroll( 9, 0, 9, 9, 0, 0, 30 )
   nAttrNumber := ScreenAttr( 9, 0 )
   Scroll( 10, 0, 10, 9 )
   nAttrDefault := ScreenAttr( 10, 0 )

   // The character as a string and as a code
   Scroll( 12, 0, 12, 9, 0, 0, NIL, "*" )
   Scroll( 13, 0, 13, 9, 0, 0, NIL, 42 )
   lChar := SaveScreen( 12, 0, 12, 9 ) == SaveScreen( 13, 0, 13, 9 )

   Scroll()
   SetPos( 0, 0 )

   s_Check( 'Up: row 2 has the old row 3         ', lUp2, .T. )
   s_Check( 'Up: row 3 has the old row 4         ', lUp3, .T. )
   s_Check( 'The cursor did not move             ', lCursor, .T. )
   s_Check( 'Down: the B row is back in row 3    ', lDown3, .T. )
   s_Check( 'Down: the C row is back in row 4    ', lDown4, .T. )
   s_Check( 'Down: the A row is lost             ', lLost, .T. )
   s_Check( 'Left by 3 columns                   ', lLeft, .T. )
   s_Check( 'nTop > nBottom changes nothing      ', lNothing, .T. )
   s_Check( 'Color string "GR+/R"                ', nAttrString, ColorToN( "GR+/R" ) )
   s_Check( 'Color attribute 30                  ', nAttrNumber, 30 )
   s_Check( 'Without xColor: SetColor()          ', nAttrDefault, ColorToN( "W/B" ) )
   s_Check( '"*" and 42 give the same cells      ', lChar, .T. )

   s_Check( 'String nTop: error 1102             ', s_ErrorCode( {|| Scroll( "1" ) } ), 1102 )
   s_Check( 'Logical nVert: error 1102           ', s_ErrorCode( {|| Scroll( 0, 0, 1, 1, .T. ) } ), 1102 )
   s_Check( 'xColor 256: error 1102              ', s_ErrorCode( {|| Scroll( 0, 0, 1, 1, 0, 0, 256 ) } ), 1102 )
   s_Check( 'xChar 65536: error 1102             ', s_ErrorCode( {|| Scroll( 0, 0, 1, 1, 0, 0, NIL, 65536 ) } ), 1102 )
   s_Check( 'Scroll() gives NIL                  ', Scroll( 0, 0, 0, 0 ), NIL )

   SetColor( cOldColor )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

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
