/*
 * $DOC$
 * $NAME$
 * DevOutPictExt()
 *
 * $ONELINER$
 * Write a value formatted with a picture at the cursor in 24-bit colors
 *
 * $SYNTAX$
 * DevOutPictExt( xValue, cPicture, nForeground, nBackground ) --> NIL
 *
 * $ARGUMENTS$
 * `xValue`: the value to write: a string, a number, a date or a logical
 * value.
 *
 * `cPicture`: the picture, as Transform() takes it, for example
 * "9,999.99" or "@!".
 *
 * `nForeground`: the color of the text as `0xRRGGBB`, from 0 to
 * 0xFFFFFF.
 *
 * `nBackground`: the color behind the text as `0xRRGGBB`, from 0 to
 * 0xFFFFFF.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DevOutPictExt() formats `xValue` with `cPicture` and writes the text on
 * the screen from the cursor in two colors of 24 bits, in place of a color
 * string. The cursor stays after the text.
 *
 * The text is the same as Transform( xValue, cPicture ) returns. An empty
 * `cPicture` gives the same text as DevOutExt().
 *
 * After SET DEVICE TO PRINTER the text goes to the printer, as in
 * DevOutPict(), and PRow() and PCol() follow it. The printer does not use
 * the colors, but they are still checked. The screen and its cursor do not
 * change.
 *
 * The colors work for this call only: the colors of SetColor() and of
 * SetColorExt() are the same after it as before.
 *
 * What goes beyond the right edge of the screen is not shown. The text
 * does not go on in the next row.
 *
 * $NOTES$
 * DevOutPictExt() needs a screen driver that shows 24-bit colors: GTWVT,
 * GTXWC, GTSDL3, GTGLFW, and GTANSI when its output is a terminal.
 * Without one it raises error 1901, also when an argument is wrong. After
 * SET DEVICE TO PRINTER no screen driver is needed. A printer that cannot
 * be written to raises error 2014, and SET DEVICE goes back to the screen.
 *
 * A missing `xValue`, NIL, an array, an object or a code block raises
 * argument error 1102. So does a missing `cPicture` or one that is not a
 * string, and a color that is missing or is not a number from 0 to
 * 0xFFFFFF.
 *
 * The example reads the 24-bit colors of a cell from bytes 5 to 7 and 9
 * to 11 of SaveScreen().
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
 * DevOutPict(), DevOutExt(), Transform(), DispOutExt(), SetColorExt(), DevPos(), PRow(), PCol()
 *
 * $DOCEND$
 */

#include "set.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // The printer is a file in the current directory
   LOCAL cFile := "devoutpictext_doc_test.prn"
   LOCAL cScreen := SaveScreen()
   LOCAL nCursorRow := Row()
   LOCAL nCursorCol := Col()
   LOCAL cColor := SetColor()
   LOCAL aExtBefore := SetColorExt()
   LOCAL aExtAfter, xResult, cText
   LOCAL nCol1, nCol2, nFore, nBack, cChar1, cChar3
   LOCAL nPrnRow, nPrnCol, lScreen

   Scroll()

   // "1,234.50" has 8 characters
   DevPos( 18, 5 )
   xResult := DevOutPictExt( 1234.5, "9,999.99", 0xFFFFFF, 0x2E8B57 )
   nCol1 := Col()
   cChar1 := s_Char( 18, 6 )
   nFore := s_Rgb( 18, 5, 5 )
   nBack := s_Rgb( 18, 5, 9 )

   // An empty picture: 10 columns for an integer
   DevPos( 19, 5 )
   DevOutPictExt( 42, "", 0x202020, 0xFFC864 )
   nCol2 := Col()

   // The picture "@!" makes capital letters
   DevPos( 20, 5 )
   DevOutPictExt( "abc", "@!", 0x202020, 0xFFC864 )
   cChar3 := s_Char( 20, 5 )

   aExtAfter := SetColorExt()

   // SET DEVICE TO PRINTER: the text goes to the printer, not to the screen
   Set( _SET_PRINTFILE, cFile )
   Set( _SET_DEVICE, "PRINTER" )
   SetPRC( 0, 0 )
   SetPos( 21, 5 )
   DevOutPictExt( "p", "@!", 0xFFFFFF, 0x2D5A88 )
   lScreen := Row() == 21 .AND. Col() == 5 .AND. !( s_Char( 21, 5 ) == "P" )
   nPrnRow := PRow()
   nPrnCol := PCol()
   Set( _SET_DEVICE, "SCREEN" )
   Set( _SET_PRINTFILE, "" )
   SetPRC( 0, 0 )
   cText := MemoRead( cFile )
   FErase( cFile )

   Inkey( 3 )
   Scroll()
   SetPos( 0, 0 )

   s_Check( 'DevOutPictExt() gives NIL            ', xResult, NIL )
   s_Check( 'Col() after "1,234.50"               ', nCol1, 13 )
   s_Check( 'The comma of "1,234.50"              ', cChar1, "," )
   s_Check( 'The foreground 0xFFFFFF              ', nFore, 0xFFFFFF )
   s_Check( 'The background 0x2E8B57              ', nBack, 0x2E8B57 )
   s_Check( 'Col() with an empty picture          ', nCol2, 15 )
   s_Check( '"@!": "abc" becomes "ABC"            ', cChar3, "A" )
   s_Check( 'SetColor() did not change            ', SetColor(), cColor )
   s_Check( 'SetColorExt() foreground the same    ', aExtAfter[ 1 ], aExtBefore[ 1 ] )
   s_Check( 'SetColorExt() background the same    ', aExtAfter[ 2 ], aExtBefore[ 2 ] )
   s_Check( 'Device printer: screen is the same   ', lScreen, .T. )
   s_Check( 'Device printer: PRow() is 0          ', nPrnRow, 0 )
   s_Check( 'Device printer: PCol() is 1          ', nPrnCol, 1 )
   s_Check( 'Device printer: the file has "P"     ', cText, "P" )
   s_Check( 'The file is deleted                  ', File( cFile ), .F. )

   s_Check( 'No picture: error 1102               ', s_ErrorCode( {|| DevOutPictExt( "x" ) } ), 1102 )
   s_Check( 'Number as picture: error 1102        ', s_ErrorCode( {|| DevOutPictExt( "x", 9, 0, 0 ) } ), 1102 )
   s_Check( 'No background: error 1102            ', s_ErrorCode( {|| DevOutPictExt( "x", "@!", 0 ) } ), 1102 )
   s_Check( 'Color string: error 1102             ', s_ErrorCode( {|| DevOutPictExt( "x", "@!", "W", 0 ) } ), 1102 )
   s_Check( 'Color above 0xFFFFFF: error 1102     ', s_ErrorCode( {|| DevOutPictExt( "x", "@!", 0, 0x1000000 ) } ), 1102 )
   s_Check( 'NIL as value: error 1102             ', s_ErrorCode( {|| DevOutPictExt( NIL, "@!", 0, 0 ) } ), 1102 )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

   SetColor( cColor )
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
