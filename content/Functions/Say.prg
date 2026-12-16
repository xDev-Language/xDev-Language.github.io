/*
 * $DOC$
 * $NAME$
 * Say()
 *
 * $ONELINER$
 * Display a value at a row and a column, with a picture and a color
 *
 * $SYNTAX$
 * Say( nRow, nCol, xValue, [cPicture], [cColor] ) --> NIL
 *
 * $ARGUMENTS$
 * `nRow`: the row of the screen, from 0.
 *
 * `nCol`: the column of the screen, from 0.
 *
 * `xValue`: the value to display: a string, a number, a date or a logical
 * value.
 *
 * `cPicture`: the picture, as Transform() takes it, for example
 * "9,999.99" or "@!". Without it, or with NIL, the value is written as
 * Transform( xValue, "" ) makes it.
 *
 * `cColor`: the color string for this call. Without it, or with NIL, the
 * text has the current color of SetColor().
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * Say() moves the cursor to `nRow`, `nCol` and writes `xValue` there. The
 * cursor stays after the text.
 *
 * The text is the same as Transform( xValue, cPicture ) returns. Without
 * `cPicture` an integer is right aligned in 10 columns, a logical value is
 * `T` or `F` and a date has the SET DATE format, as in DevOut().
 *
 * On the screen Say() writes the same text in the same place as the
 * command `@ nRow, nCol SAY xValue [PICTURE cPicture] [COLOR cColor]`.
 * The command does not call Say(): it calls DevPos() and then DevOut() or
 * DevOutPict(). The difference is the device:
 *
 * - Say() always writes on the screen, also after SET DEVICE TO PRINTER.
 *   PRow() and PCol() do not change.
 * - `@ ... SAY` follows SET DEVICE and with SET DEVICE TO PRINTER writes
 *   to the printer.
 *
 * `cColor` works for this call only: SetColor() returns the same colors
 * after it as before.
 *
 * What goes beyond the right edge of the screen is not shown. The text
 * does not go on in the next row and the screen does not scroll.
 *
 * $NOTES$
 * Say() needs a screen driver. Without one it raises error 1901, also
 * when an argument is wrong.
 *
 * A missing `nRow` or `nCol`, or one that is not a number, raises
 * argument error 1102. So does a missing `xValue`, NIL, an array, an
 * object or a code block. `cPicture` or `cColor` that is given and is not
 * a string or NIL raises argument error 1102 too.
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
 * DevPos(), DevOut(), DevOutPict(), DispOutAt(), Transform(), SetColor(), PRow(), PCol()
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
   LOCAL cFile := "say_doc_test.prn"
   LOCAL cScreen := SaveScreen()
   LOCAL nCursorRow := Row()
   LOCAL nCursorCol := Col()
   LOCAL cColor := SetColor()
   LOCAL xResult, cText, lCursor1, nCol2, cChar2, nAttr3, cChar3, nAttr4, lSame
   LOCAL lScreen, nPrnRow, nPrnCol

   Scroll()

   // The cursor goes to the position and stands after the text
   xResult := Say( 14, 5, "abc" )
   lCursor1 := Row() == 14 .AND. Col() == 8

   // With a picture: "1,234.50" has 8 characters
   Say( 15, 5, 1234.5, "9,999.99" )
   nCol2 := Col()
   cChar2 := s_Char( 15, 6 )

   // A picture and a color for this call only
   Say( 16, 5, "abc", "@!", "GR+/B" )
   nAttr3 := ScreenAttr( 16, 5 )
   cChar3 := s_Char( 16, 5 )

   // A color without a picture
   Say( 17, 5, "x", NIL, "W+/R" )
   nAttr4 := ScreenAttr( 17, 5 )

   // On the screen the same text as @ ... SAY, which calls DevPos() and DevOutPict()
   DevPos( 18, 5 )
   DevOutPict( 42, "9999" )
   Say( 19, 5, 42, "9999" )
   lSame := SaveScreen( 18, 5, 18, 14 ) == SaveScreen( 19, 5, 19, 14 )

   // SET DEVICE TO PRINTER: Say() still writes on the screen
   Set( _SET_PRINTFILE, cFile )
   Set( _SET_DEVICE, "PRINTER" )
   SetPRC( 0, 0 )
   Say( 20, 5, "P" )
   lScreen := Row() == 20 .AND. Col() == 6 .AND. s_Char( 20, 5 ) == "P"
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

   s_Check( 'Say() gives NIL                      ', xResult, NIL )
   s_Check( 'The cursor after "abc"               ', lCursor1, .T. )
   s_Check( 'Col() after "1,234.50"               ', nCol2, 13 )
   s_Check( 'The comma of "1,234.50"              ', cChar2, "," )
   s_Check( 'The color "GR+/B"                    ', nAttr3, ColorToN( "GR+/B" ) )
   s_Check( '"@!": "abc" becomes "ABC"            ', cChar3, "A" )
   s_Check( 'The color "W+/R" without a picture   ', nAttr4, ColorToN( "W+/R" ) )
   s_Check( 'SetColor() did not change            ', SetColor(), cColor )
   s_Check( 'The same text as @ ... SAY           ', lSame, .T. )
   s_Check( 'Device printer: written on screen    ', lScreen, .T. )
   s_Check( 'Device printer: PRow() is 0          ', nPrnRow, 0 )
   s_Check( 'Device printer: PCol() is 0          ', nPrnCol, 0 )
   s_Check( 'Device printer: the file is empty    ', cText, "" )
   s_Check( 'The file is deleted                  ', File( cFile ), .F. )

   s_Check( 'No argument: error 1102              ', s_ErrorCode( {|| Say() } ), 1102 )
   s_Check( 'String as nRow: error 1102           ', s_ErrorCode( {|| Say( "1", 0, "x" ) } ), 1102 )
   s_Check( 'No value: error 1102                 ', s_ErrorCode( {|| Say( 0, 0 ) } ), 1102 )
   s_Check( 'NIL as value: error 1102             ', s_ErrorCode( {|| Say( 0, 0, NIL ) } ), 1102 )
   s_Check( 'Number as picture: error 1102        ', s_ErrorCode( {|| Say( 0, 0, "x", 9 ) } ), 1102 )
   s_Check( 'Number as color: error 1102          ', s_ErrorCode( {|| Say( 0, 0, "x", "@!", 1 ) } ), 1102 )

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
