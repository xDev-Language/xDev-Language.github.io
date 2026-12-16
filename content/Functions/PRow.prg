/*
 * $DOC$
 * $NAME$
 * PRow()
 *
 * $ONELINER$
 * Return the row of the printhead
 *
 * $SYNTAX$
 * PRow() --> nRow
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The row of the printhead, a number. 0 when the program starts.
 *
 * $DESCRIPTION$
 * PRow() returns the row that the program counts for the printer. It is
 * not read from the printer: the runtime counts what it writes to it.
 * PRow() changes with each text that goes to the printer:
 *
 * - A line end, Chr( 10 ), adds 1 to PRow() and sets PCol() to 0.
 * - A form feed, Chr( 12 ), sets PRow() and PCol() to 0.
 * - A carriage return, Chr( 13 ), sets only PCol() to 0.
 *
 * The text goes to the printer through:
 *
 * - DevPos(), DevOut() and DevOutPict() with SET DEVICE TO PRINTER, and
 *   so @ ... SAY of std.ch.
 * - QOut() and QQOut() with SET PRINTER ON. QOut() starts a new line, so
 *   it adds 1 to PRow().
 * - EJECT of std.ch, which calls __Eject() and writes a form feed.
 *
 * DevPos() with a row smaller than PRow() starts a new page, so PRow()
 * goes back to 0 and then on to the row.
 *
 * SetPRC( nRow, nCol ) sets PRow() and PCol() without writing anything
 * to the printer. A program calls it after SET PRINTER TO another file,
 * because the new file does not set PRow() and PCol() to 0, or after it
 * wrote control codes that do not move the printhead.
 *
 * PRow() is not the row of the screen. Row() returns that one.
 *
 * $NOTES$
 * PRow() needs no screen driver and raises no error. Arguments are
 * ignored.
 *
 * When the printer cannot be opened nothing is written and PRow() does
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
 * PCol(), DevPos(), QOut(), QQOut()
 *
 * $DOCEND$
 */

#include "set.ch"

PROCEDURE Main()

   // The printer is a file in the current directory
   LOCAL cFile := "prow_doc_test.prn"

   Set( _SET_PRINTFILE, cFile )
   Set( _SET_DEVICE, "PRINTER" )

   SetPRC( 0, 0 )
   s_Check( 'PRow() after SetPRC( 0, 0 )         ', PRow(), 0 )

   DevPos( 3, 0 )
   s_Check( 'PRow() after DevPos( 3, 0 )         ', PRow(), 3 )

   // A line end in the text
   DevOut( "Total" + Chr( 10 ) )
   s_Check( 'PRow() after a line end             ', PRow(), 4 )
   s_Check( 'PCol() after a line end             ', PCol(), 0 )

   // QOut() with SET PRINTER ON, without the console
   Set( _SET_CONSOLE, .F. )
   Set( _SET_PRINTER, .T. )
   QOut( "Sum" )
   Set( _SET_PRINTER, .F. )
   Set( _SET_CONSOLE, .T. )
   s_Check( 'PRow() after QOut( "Sum" )          ', PRow(), 5 )

   // A new page
   __Eject()
   s_Check( 'PRow() after __Eject()              ', PRow(), 0 )

   // SetPRC() writes nothing
   SetPRC( 10, 4 )
   s_Check( 'PRow() after SetPRC( 10, 4 )        ', PRow(), 10 )

   // A row smaller than PRow(): a new page, then 2 line ends
   DevPos( 2, 0 )
   s_Check( 'PRow() after DevPos( 2, 0 )         ', PRow(), 2 )

   Set( _SET_DEVICE, "SCREEN" )
   Set( _SET_PRINTFILE, "" )
   SetPRC( 0, 0 )

   FErase( cFile )
   s_Check( 'The file is deleted                 ', File( cFile ), .F. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
