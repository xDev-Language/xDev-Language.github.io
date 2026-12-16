/*
 * $DOC$
 * $NAME$
 * DevOut()
 *
 * $ONELINER$
 * Write a value to the screen or to the printer, as SET DEVICE says
 *
 * $SYNTAX$
 * DevOut( xValue, [cColor] ) --> NIL
 *
 * $ARGUMENTS$
 * `xValue`: the value to write: a string, a number, a date or a logical
 * value.
 *
 * `cColor`: the color string for this call. Without it, or with NIL, the
 * text has the current color of SetColor(). It works only on the screen.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DevOut() writes `xValue` to the current device. SET DEVICE decides
 * which device that is.
 *
 * The value becomes text as Transform( xValue, "" ) makes it:
 *
 * | Value | Written as |
 * |---|---|
 * | string | the text itself |
 * | integer | right aligned in 10 columns, more when it has more digits |
 * | other number | with the decimals of SET DECIMALS, as Transform() writes it |
 * | date | in the SET DATE format |
 * | logical | `T` or `F` |
 *
 * So DevOut( 42 ) writes 8 spaces and then `42`, and DevOut( .T. ) writes
 * only `T`. QOut() writes numbers and logical values in another way.
 *
 * With SET DEVICE TO SCREEN, the start setting, DevOut() writes the text
 * on the screen from the cursor and leaves the cursor after it, like
 * DispOut(). What goes beyond the right edge of the screen is not shown.
 * The text does not go on in the next row and the screen does not scroll.
 * The cursor then stands at MaxCol() + 1. `cColor` works for this call
 * only: SetColor() returns the same colors after it as before. PRow() and
 * PCol() do not change.
 *
 * With SET DEVICE TO PRINTER DevOut() writes the text to the printer and
 * the cursor of the screen does not move. `cColor` is ignored, but it
 * must still be a string or NIL. PRow() and PCol() follow the text:
 *
 * - Each character adds 1 to PCol(). A character of several bytes counts
 *   once.
 * - A line end, Chr( 10 ), adds 1 to PRow() and sets PCol() to 0.
 * - A form feed, Chr( 12 ), sets PRow() and PCol() to 0.
 * - A carriage return, Chr( 13 ), sets PCol() to 0.
 *
 * DevOut() does not add SET MARGIN. Only DevPos() adds it to the column.
 *
 * The printer is the file of SET PRINTER TO. Without one DevOut() opens
 * the printer port of the system.
 *
 * The command @ ... SAY of std.ch calls DevPos() and then DevOut(). With a
 * PICTURE it calls DevOutPict() instead.
 *
 * $NOTES$
 * On the screen DevOut() needs a screen driver. Without one it raises
 * error 1901, also when an argument is wrong. With SET DEVICE TO PRINTER
 * it needs no screen driver.
 *
 * A missing `xValue`, NIL, an array, an object or a code block raises
 * argument error 1102. `cColor` that is given and is not a string or NIL
 * raises argument error 1102, on the printer too.
 *
 * When the printer cannot be opened, DevOut() raises error 2014. Before
 * the error SET PRINTER goes off and SET DEVICE goes back to the screen.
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
 * DevPos(), DevOutPict(), DevOutExt(), DispOut(), PRow(), PCol(), SetPRC(), Transform(), SetColor()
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
   LOCAL cFile := "devout_doc_test.prn"
   LOCAL cColor, cText, cExpected, xResult, lCursor
   LOCAL nCol1, nCol2, nCol3, nRow4, nCol4, nAttr, nRowBefore, nColBefore

   Scroll()
   cColor := SetColor()

   // On the screen the text starts at the cursor and the cursor follows it
   DevPos( 18, 5 )
   xResult := DevOut( "abc" )
   nCol1 := Col()

   // An integer takes 10 columns
   DevOut( 42 )
   nCol2 := Col()

   // A logical value is one letter
   DevOut( .T. )
   nCol3 := Col()

   // A color for this call only
   DevPos( 19, 5 )
   DevOut( "X", "GR+/B" )
   nAttr := ScreenAttr( 19, 5 )

   // The text stops at the right edge of the screen
   DevPos( 20, MaxCol() - 1 )
   DevOut( "abcd" )
   nRow4 := Row()
   nCol4 := Col()

   SetPos( 0, 0 )

   s_Check( 'DevOut() gives NIL                   ', xResult, NIL )
   s_Check( 'Screen: Col() after "abc"            ', nCol1, 8 )
   s_Check( 'Screen: Col() after 42               ', nCol2, 18 )
   s_Check( 'Screen: Col() after .T.              ', nCol3, 19 )
   s_Check( 'Screen: the color of "X"             ', nAttr, ColorToN( "GR+/B" ) )
   s_Check( 'Screen: SetColor() did not change    ', SetColor(), cColor )
   s_Check( 'Screen: the row at the right edge    ', nRow4, 20 )
   s_Check( 'Screen: the column at the right edge ', nCol4, MaxCol() + 1 )

   s_Check( 'No argument: error 1102              ', s_ErrorCode( {|| DevOut() } ), 1102 )
   s_Check( 'NIL: error 1102                      ', s_ErrorCode( {|| DevOut( NIL ) } ), 1102 )
   s_Check( 'Array: error 1102                    ', s_ErrorCode( {|| DevOut( { 1 } ) } ), 1102 )
   s_Check( 'Number as color: error 1102          ', s_ErrorCode( {|| DevOut( "x", 1 ) } ), 1102 )

   // On the printer the text goes to the file
   Set( _SET_PRINTFILE, cFile )
   Set( _SET_DEVICE, "PRINTER" )
   SetPRC( 0, 0 )

   nRowBefore := Row()
   nColBefore := Col()
   DevOut( "AB" )
   lCursor := Row() == nRowBefore .AND. Col() == nColBefore
   s_Check( 'Printer: PCol() after "AB"           ', PCol(), 2 )
   s_Check( 'Printer: the cursor did not move     ', lCursor, .T. )

   DevOut( 42 )
   s_Check( 'Printer: PCol() after 42             ', PCol(), 12 )

   // The color is ignored on the printer
   DevOut( "C", "GR+/B" )
   s_Check( 'Printer: PCol() after "C"            ', PCol(), 13 )

   // SET MARGIN is not added by DevOut()
   Set( _SET_MARGIN, 4 )
   DevOut( "M" )
   Set( _SET_MARGIN, 0 )
   s_Check( 'Printer: PCol() with SET MARGIN 4    ', PCol(), 14 )

   // A line end in the text
   DevOut( "x" + Chr( 10 ) )
   s_Check( 'Printer: PRow() after a line end     ', PRow(), 1 )
   s_Check( 'Printer: PCol() after a line end     ', PCol(), 0 )

   s_Check( 'Printer: number as color: error 1102 ', s_ErrorCode( {|| DevOut( "x", 1 ) } ), 1102 )

   Set( _SET_DEVICE, "SCREEN" )
   Set( _SET_PRINTFILE, "" )
   SetPRC( 0, 0 )

   cText := MemoRead( cFile )
   cExpected := "AB" + Space( 8 ) + "42" + "C" + "M" + "x" + Chr( 10 )
   s_Check( 'Printer: the text of the file        ', cText, cExpected )

   FErase( cFile )
   s_Check( 'The file is deleted                  ', File( cFile ), .F. )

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
