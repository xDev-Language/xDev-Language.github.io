/*
 * $DOC$
 * $NAME$
 * Cls()
 *
 * $ONELINER$
 * Clear the screen and move the cursor to the top left corner
 *
 * $SYNTAX$
 * Cls() --> NIL
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * Cls() fills every cell of the screen with one character in one color
 * and then moves the cursor to row 0, column 0.
 *
 * The character is the one of SetClearB(), a space when the program has
 * not set another one.
 *
 * The color is the one that the program has set with SetClearA(). When it
 * has set none, or after SetClearA() without an argument, Cls() clears in
 * the current color: the standard color of SetColor(), or the color that
 * ColorSelect() chose.
 *
 * When a window of WOpen() is selected, Cls() clears only this window and
 * the cursor goes to its top left corner, row 0 and column 0 of the
 * window. The screen around the window does not change.
 *
 * The commands CLS and CLEAR SCREEN of std.ch call Cls(). The command
 * CLEAR calls Cls() too, and then it ends the GETs: ReadKill( .T. ) and an
 * empty array GetList.
 *
 * Cls() writes only to the screen. SET DEVICE TO PRINTER, PRow() and
 * PCol() do not matter.
 *
 * $NOTES$
 * Cls() needs a screen driver. Without one it raises error 1901.
 *
 * Arguments are ignored.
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
 * Scroll(), SetPos(), SetColor(), ColorSelect(), SetClearA(), SetClearB(), WOpen(), ClWin()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cColor := SetColor()
   LOCAL xResult, nRow1, nCol1, lFound1, lFound2, lFound5
   LOCAL nAttr, nAttrClear, nAttrBack
   LOCAL nWindow, nRow2, nCol2, lFound3, lFound4, nCode

   // Text on the screen, the cursor in the middle
   SetColor( "W+/B" )
   DispOutAt( 5, 5, "SCREEN_MARKER" )
   SetPos( 10, 10 )

   // A space in the current color
   xResult := Cls()
   nRow1 := Row()
   nCol1 := Col()
   nAttr := ScreenAttr( 5, 5 )
   lFound1 := ScreenMark( "SCREEN_MARKER", "W/N", .T. )

   // The character of SetClearB() and the color of SetClearA()
   SetClearB( "#" )
   SetClearA( "GR+/R" )
   Cls()
   nAttrClear := ScreenAttr( 5, 5 )
   lFound2 := ScreenMark( "#", "W/N", .T. )

   // Without an argument: a space and the current color again
   SetClearB()
   SetClearA()
   Cls()
   nAttrBack := ScreenAttr( 5, 5 )
   lFound5 := ScreenMark( "#", "W/N", .T. )

   // A window: Cls() clears only the window
   DispOutAt( 2, 0, "OUTSIDE_MARKER" )
   nWindow := WOpen( 5, 10, 12, 50, .T. )
   DispOutAt( 1, 1, "WINDOW_MARKER" )
   SetPos( 3, 3 )
   Cls()
   nRow2 := Row()
   nCol2 := Col()
   lFound3 := ScreenMark( "WINDOW_MARKER", "W/N", .T. )
   WClose()
   lFound4 := ScreenMark( "OUTSIDE_MARKER", "W+/B", .T. )

   // Arguments are ignored and raise no error. The results are shown on
   // the clear screen.
   nCode := s_ErrorCode( {|| Cls( "x", 1 ) } )

   s_Check( 'Cls() gives NIL                      ', xResult, NIL )
   s_Check( 'Row() after Cls()                    ', nRow1, 0 )
   s_Check( 'Col() after Cls()                    ', nCol1, 0 )
   s_Check( 'The text is gone                     ', lFound1, .F. )
   s_Check( 'The cells have the color of W+/B     ', nAttr, ColorToN( "W+/B" ) )
   s_Check( 'SetClearB( "#" ): "#" in the cells   ', lFound2, .T. )
   s_Check( 'SetClearA( "GR+/R" ): its color      ', nAttrClear, ColorToN( "GR+/R" ) )
   s_Check( 'SetClearB(): no "#"                  ', lFound5, .F. )
   s_Check( 'SetClearA(): W+/B again              ', nAttrBack, ColorToN( "W+/B" ) )
   s_Check( 'WOpen() opened window 1              ', nWindow, 1 )
   s_Check( 'Window: Row() after Cls()            ', nRow2, 0 )
   s_Check( 'Window: Col() after Cls()            ', nCol2, 0 )
   s_Check( 'Window: the text is gone             ', lFound3, .F. )
   s_Check( 'The text outside the window stays    ', lFound4, .T. )
   s_Check( 'Arguments raise no error             ', nCode, 0 )

   SetColor( cColor )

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
