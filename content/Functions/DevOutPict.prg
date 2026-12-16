/*
 * $DOC$
 * $NAME$
 * DevOutPict()
 *
 * $ONELINER$
 * Write a value formatted with a picture to the screen or to the printer
 *
 * $SYNTAX$
 * DevOutPict( xValue, cPicture, [cColor] ) --> NIL
 *
 * $ARGUMENTS$
 * `xValue`: the value to write: a string, a number, a date or a logical
 * value.
 *
 * `cPicture`: the picture, as Transform() takes it, for example
 * "9,999.99" or "@!".
 *
 * `cColor`: the color string for this call. Without it, or with NIL, the
 * text has the current color of SetColor(). It works only on the screen.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DevOutPict() formats `xValue` with `cPicture` and writes the text to the
 * current device. The text is the same as Transform( xValue, cPicture )
 * returns. An empty `cPicture` gives the same text as DevOut().
 *
 * SET DEVICE decides where the text goes. DevOutPict() works there as
 * DevOut() does:
 *
 * - With SET DEVICE TO SCREEN, the start setting, the text is written on
 *   the screen from the cursor and the cursor stands after it. What goes
 *   beyond the right edge of the screen is not shown and the screen does
 *   not scroll. `cColor` works for this call only. PRow() and PCol() do
 *   not change.
 * - With SET DEVICE TO PRINTER the text goes to the printer and the cursor
 *   of the screen does not move. `cColor` is ignored, but it must still be
 *   a string or NIL. Each character adds 1 to PCol(), a line end adds 1 to
 *   PRow(). SET MARGIN is not added.
 *
 * The printer is the file of SET PRINTER TO. Without one DevOutPict()
 * opens the printer port of the system.
 *
 * The command @ ... SAY ... PICTURE of std.ch calls DevPos() and then
 * DevOutPict(). The COLOR clause becomes `cColor`.
 *
 * $NOTES$
 * On the screen DevOutPict() needs a screen driver. Without one it raises
 * error 1901, also when an argument is wrong. With SET DEVICE TO PRINTER
 * it needs no screen driver.
 *
 * A missing `xValue`, NIL, an array, an object or a code block raises
 * argument error 1102. A missing `cPicture` or one that is not a string
 * raises argument error 1102. `cColor` that is given and is not a string
 * or NIL raises argument error 1102, on the printer too.
 *
 * When the printer cannot be opened, DevOutPict() raises error 2014.
 * Before the error SET PRINTER goes off and SET DEVICE goes back to the
 * screen.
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
 * DevOut(), DevOutPictExt(), DevPos(), Transform(), PRow(), PCol(), SetPRC(), DispOut(), SetColor()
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
   LOCAL cFile := "devoutpict_doc_test.prn"
   LOCAL cColor, cText, cExpected, xResult, lCursor
   LOCAL nCol1, nCol2, nAttr, nRowBefore, nColBefore

   Scroll()
   cColor := SetColor()

   // On the screen: "1,234.50" has 8 characters
   DevPos( 18, 5 )
   xResult := DevOutPict( 1234.5, "9,999.99" )
   nCol1 := Col()

   // An empty picture works as DevOut(): 10 columns for an integer
   DevPos( 19, 5 )
   DevOutPict( 42, "" )
   nCol2 := Col()

   // A color for this call only
   DevPos( 20, 5 )
   DevOutPict( "abc", "@!", "GR+/B" )
   nAttr := ScreenAttr( 20, 5 )

   SetPos( 0, 0 )

   s_Check( 'DevOutPict() gives NIL               ', xResult, NIL )
   s_Check( 'Screen: Col() after "1,234.50"       ', nCol1, 13 )
   s_Check( 'Screen: Col() with an empty picture  ', nCol2, 15 )
   s_Check( 'Screen: the color of "ABC"           ', nAttr, ColorToN( "GR+/B" ) )
   s_Check( 'Screen: SetColor() did not change    ', SetColor(), cColor )

   s_Check( 'No picture: error 1102               ', s_ErrorCode( {|| DevOutPict( "x" ) } ), 1102 )
   s_Check( 'Number as picture: error 1102        ', s_ErrorCode( {|| DevOutPict( "x", 9 ) } ), 1102 )
   s_Check( 'NIL as value: error 1102             ', s_ErrorCode( {|| DevOutPict( NIL, "@!" ) } ), 1102 )
   s_Check( 'Number as color: error 1102          ', s_ErrorCode( {|| DevOutPict( "x", "@!", 1 ) } ), 1102 )

   // On the printer the text goes to the file
   Set( _SET_PRINTFILE, cFile )
   Set( _SET_DEVICE, "PRINTER" )
   SetPRC( 0, 0 )

   nRowBefore := Row()
   nColBefore := Col()
   DevOutPict( 1234.5, "9,999.99" )
   lCursor := Row() == nRowBefore .AND. Col() == nColBefore
   s_Check( 'Printer: PCol() after "1,234.50"     ', PCol(), 8 )
   s_Check( 'Printer: the cursor did not move     ', lCursor, .T. )

   // The color is ignored on the printer
   DevOutPict( "abc", "@!", "GR+/B" )
   s_Check( 'Printer: PCol() after "ABC"          ', PCol(), 11 )

   DevOutPict( .T., "Y" )
   s_Check( 'Printer: PCol() after "Y"            ', PCol(), 12 )

   Set( _SET_DEVICE, "SCREEN" )
   Set( _SET_PRINTFILE, "" )
   SetPRC( 0, 0 )

   // The text is the text of Transform()
   cText := MemoRead( cFile )
   cExpected := Transform( 1234.5, "9,999.99" ) + Transform( "abc", "@!" ) + Transform( .T., "Y" )
   s_Check( 'Printer: the text of the file        ', cText, cExpected )
   s_Check( 'Printer: the text is "1,234.50ABCY"  ', cText, "1,234.50ABCY" )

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
