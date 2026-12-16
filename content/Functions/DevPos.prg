/*
 * $DOC$
 * $NAME$
 * DevPos()
 *
 * $ONELINER$
 * Move the cursor or the printhead to a row and a column
 *
 * $SYNTAX$
 * DevPos( nRow, nCol ) --> NIL
 *
 * $ARGUMENTS$
 * `nRow`: the new row, from 0.
 *
 * `nCol`: the new column, from 0.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * DevPos() moves the position of the current device. SET DEVICE decides
 * which device that is.
 *
 * With SET DEVICE TO SCREEN, the start setting, DevPos() moves the cursor
 * of the screen like SetPos(). A negative row or column becomes 0. A
 * position beyond the edge of the screen is kept, Row() and Col() return
 * it. PRow() and PCol() do not change.
 *
 * With SET DEVICE TO PRINTER DevPos() moves the printhead and writes to
 * the printer what it takes to get there. The cursor of the screen does
 * not move. The column of SET MARGIN is added to `nCol`. Then:
 *
 * - `nRow` smaller than PRow() starts a new page: DevPos() writes a form
 *   feed, Chr( 12 ), and a carriage return, Chr( 13 ). PRow() and PCol()
 *   are 0 after them.
 * - While PRow() is smaller than `nRow`, DevPos() writes the line end of
 *   the system, Eol(). Each line end adds 1 to PRow() and sets PCol()
 *   to 0.
 * - A column smaller than PCol() starts the line again: DevPos() writes
 *   a carriage return, Chr( 13 ), and PCol() is 0.
 * - Last, DevPos() writes spaces up to the column.
 *
 * So a row that the printhead has already passed costs a new page, and a
 * column it has passed costs a new start of the line. The printhead never
 * goes back up on the same page. A negative `nRow` also starts a new page
 * when PRow() is above 0.
 *
 * The printer is the file of SET PRINTER TO. Without one DevPos() opens
 * the printer port of the system.
 *
 * The command @ ... SAY of std.ch calls DevPos() and then DevOut() or
 * DevOutPict(), so @ ... SAY writes to the screen or to the printer.
 *
 * $NOTES$
 * On the screen DevPos() needs a screen driver. Without one it raises
 * error 1901, also when an argument is wrong. With SET DEVICE TO PRINTER
 * it needs no screen driver.
 *
 * `nRow` or `nCol` that is missing or not a number raises argument error
 * 1102.
 *
 * When the printer cannot be opened, DevPos() raises error 2014. Before
 * the error SET PRINTER goes off and SET DEVICE goes back to the screen.
 *
 * SET PRINTER TO another file does not set PRow() and PCol() to 0.
 * SetPRC( nRow, nCol ) sets them without writing to the printer.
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
 * PRow(), PCol(), SetPos(), Row(), Col(), DispOutAt(), QOut(), Eol()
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
   LOCAL cFile := "devpos_doc_test.prn"
   LOCAL cText, cExpected
   LOCAL nRow1, nCol1, nRow2, nCol2, nRowBefore, nColBefore, lCursor

   Scroll()

   // On the screen DevPos() moves the cursor. The positions are kept
   // before QOut() moves the cursor again.
   DevPos( 15, 10 )
   nRow1 := Row()
   nCol1 := Col()
   DevPos( -3, -1 )
   nRow2 := Row()
   nCol2 := Col()
   SetPos( 0, 0 )

   s_Check( 'Screen: Row() after DevPos( 15, 10 ) ', nRow1, 15 )
   s_Check( 'Screen: Col() after DevPos( 15, 10 ) ', nCol1, 10 )
   s_Check( 'Screen: a negative row becomes 0     ', nRow2, 0 )
   s_Check( 'Screen: a negative column becomes 0  ', nCol2, 0 )

   s_Check( 'String row: error 1102               ', s_ErrorCode( {|| DevPos( "1", 2 ) } ), 1102 )
   s_Check( 'No column: error 1102                ', s_ErrorCode( {|| DevPos( 1 ) } ), 1102 )

   // On the printer DevPos() writes line ends and spaces
   Set( _SET_PRINTFILE, cFile )
   Set( _SET_DEVICE, "PRINTER" )
   SetPRC( 0, 0 )

   nRowBefore := Row()
   nColBefore := Col()
   DevPos( 2, 5 )
   lCursor := Row() == nRowBefore .AND. Col() == nColBefore
   s_Check( 'Printer: PRow() after DevPos( 2, 5 ) ', PRow(), 2 )
   s_Check( 'Printer: PCol() after DevPos( 2, 5 ) ', PCol(), 5 )
   s_Check( 'Printer: the cursor did not move     ', lCursor, .T. )

   DevOut( "AB" )
   s_Check( 'Printer: PCol() after "AB"           ', PCol(), 7 )

   // A column to the left: carriage return and spaces
   DevPos( 2, 3 )
   s_Check( 'Printer: PCol() after DevPos( 2, 3 ) ', PCol(), 3 )

   // A row above: a new page and one line end
   DevPos( 1, 0 )
   s_Check( 'Printer: PRow() after DevPos( 1, 0 ) ', PRow(), 1 )
   s_Check( 'DevPos() gives NIL                   ', DevPos( 1, 0 ), NIL )

   Set( _SET_DEVICE, "SCREEN" )
   Set( _SET_PRINTFILE, "" )

   cText := MemoRead( cFile )
   cExpected := Eol() + Eol() + Space( 5 ) + "AB" + Chr( 13 ) + Space( 3 ) + Chr( 12 ) + Chr( 13 ) + Eol()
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
