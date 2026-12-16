/*
 * $DOC$
 * $NAME$
 * PCol()
 *
 * $ONELINER$
 * Return the column of the printhead
 *
 * $SYNTAX$
 * PCol() --> nCol
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The column of the printhead, a number. 0 when the program starts.
 *
 * $DESCRIPTION$
 * PCol() returns the column that the program counts for the printer. It
 * is not read from the printer: the runtime counts what it writes to it.
 *
 * Each character written to the printer adds 1 to PCol(). A character of
 * several bytes, such as "ą", counts once. A carriage return, Chr( 13 ),
 * a line end, Chr( 10 ), and a form feed, Chr( 12 ), set PCol() to 0.
 *
 * The text goes to the printer through DevPos(), DevOut() and
 * DevOutPict() with SET DEVICE TO PRINTER, through QOut() and QQOut()
 * with SET PRINTER ON, and through EJECT of std.ch.
 *
 * SET MARGIN moves the text on the printer to the right, and PCol()
 * counts the margin too:
 *
 * - DevPos( nRow, nCol ) adds the margin to `nCol`, so PCol() is
 *   `nCol` plus the margin after it.
 * - QOut() with SET PRINTER ON writes the margin as spaces after each
 *   new line.
 *
 * A program can write to the printer at a column relative to the last
 * text, for example DevPos( PRow(), PCol() + 2 ). With a margin it must
 * take the margin off PCol() first, because DevPos() adds it again.
 *
 * SetPRC( nRow, nCol ) sets PRow() and PCol() without writing anything
 * to the printer. SET PRINTER TO another file does not set them to 0.
 *
 * PCol() is not the column of the screen. Col() returns that one.
 *
 * $NOTES$
 * PCol() needs no screen driver and raises no error. Arguments are
 * ignored.
 *
 * When the printer cannot be opened nothing is written and PCol() does
 * not change.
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
 * PRow(), DevPos(), QOut(), QQOut()
 *
 * $DOCEND$
 */

#include "set.ch"

PROCEDURE Main()

   // The printer is a file in the current directory
   LOCAL cFile := "pcol_doc_test.prn"
   LOCAL nMargin

   Set( _SET_PRINTFILE, cFile )
   Set( _SET_DEVICE, "PRINTER" )

   SetPRC( 0, 0 )
   s_Check( 'PCol() after SetPRC( 0, 0 )         ', PCol(), 0 )

   DevPos( 0, 4 )
   s_Check( 'PCol() after DevPos( 0, 4 )         ', PCol(), 4 )

   DevOut( "Name" )
   s_Check( 'PCol() after "Name"                 ', PCol(), 8 )

   // Two characters of two bytes each count as 2
   DevOut( "ąę" )
   s_Check( 'PCol() after "ąę"                   ', PCol(), 10 )

   // Two columns after the last text
   DevPos( PRow(), PCol() + 2 )
   s_Check( 'PCol() after PCol() + 2             ', PCol(), 12 )

   DevOut( Chr( 13 ) )
   s_Check( 'PCol() after a carriage return      ', PCol(), 0 )

   // The margin is added to the column
   nMargin := Set( _SET_MARGIN, 3 )
   DevPos( 1, 2 )
   s_Check( 'PCol() after DevPos( 1, 2 ), margin ', PCol(), 5 )
   Set( _SET_MARGIN, nMargin )

   SetPRC( 7, 20 )
   s_Check( 'PCol() after SetPRC( 7, 20 )        ', PCol(), 20 )

   Set( _SET_DEVICE, "SCREEN" )
   Set( _SET_PRINTFILE, "" )
   SetPRC( 0, 0 )

   FErase( cFile )
   s_Check( 'The file is deleted                 ', File( cFile ), .F. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
