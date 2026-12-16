/*
 * $DOC$
 * $NAME$
 * SetPRC()
 *
 * $ONELINER$
 * Set the values of PRow() and PCol() without printing
 *
 * $SYNTAX$
 * SetPRC( nRow, nCol ) --> NIL
 *
 * $ARGUMENTS$
 * `nRow`: the new value of PRow().
 *
 * `nCol`: the new value of PCol().
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * The runtime does not read the position of the printhead from the
 * printer. It counts what it writes to the printer and keeps the row in
 * PRow() and the column in PCol(). SetPRC() sets these two values. It
 * writes nothing to the printer and does not open it.
 *
 * A program calls SetPRC():
 *
 * - after SET PRINTER TO another file, because the new file does not set
 *   PRow() and PCol() to 0,
 * - after it wrote control codes of the printer with DevOut() or QQOut().
 *   These codes count as characters in PCol(), although the printhead
 *   does not move for them. SetPRC( PRow(), nColBefore ) takes them off.
 *
 * DevPos() uses the new values at once: after SetPRC( 2, 0 ) a
 * DevPos( 3, 0 ) writes only one line end, and DevPos( 1, 0 ) starts a new
 * page.
 *
 * SetPRC() works with SET DEVICE TO SCREEN too. The cursor of the screen,
 * Row() and Col(), does not change. Negative numbers are kept as they
 * are, PRow() and PCol() then return them.
 *
 * $NOTES$
 * SetPRC() needs no screen driver.
 *
 * `nRow` or `nCol` that is missing or not a number raises argument error
 * 1102. PRow() and PCol() keep their values then, also when `nRow` is
 * right.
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
 * PRow(), PCol(), DevPos(), DevOut(), QQOut(), Eol()
 *
 * $DOCEND$
 */

#include "set.ch"

PROCEDURE Main()

   // The printer is a file in the current directory
   LOCAL cFile := "setprc_doc_test.prn"
   LOCAL xResult, cText1, cText2

   xResult := SetPRC( 5, 10 )
   s_Check( 'SetPRC() gives NIL                  ', xResult, NIL )
   s_Check( 'PRow() after SetPRC( 5, 10 )        ', PRow(), 5 )
   s_Check( 'PCol() after SetPRC( 5, 10 )        ', PCol(), 10 )

   // SetPRC() writes nothing to the printer
   Set( _SET_PRINTFILE, cFile )
   SetPRC( 3, 4 )
   Set( _SET_PRINTFILE, "" )
   cText1 := MemoRead( cFile )
   s_Check( 'The printer file is empty           ', cText1, "" )

   // DevPos() goes on from the new values: one line end only
   Set( _SET_PRINTFILE, cFile )
   Set( _SET_DEVICE, "PRINTER" )
   SetPRC( 2, 0 )
   DevPos( 3, 0 )
   Set( _SET_DEVICE, "SCREEN" )
   Set( _SET_PRINTFILE, "" )
   s_Check( 'PRow() after DevPos( 3, 0 )         ', PRow(), 3 )
   cText2 := MemoRead( cFile )
   s_Check( 'DevPos() wrote one line end         ', cText2, Eol() )

   // Negative numbers are kept
   SetPRC( -1, -2 )
   s_Check( 'PRow() after SetPRC( -1, -2 )       ', PRow(), -1 )
   s_Check( 'PCol() after SetPRC( -1, -2 )       ', PCol(), -2 )

   // An error keeps both values
   SetPRC( 7, 8 )
   s_Check( 'No argument: error 1102             ', s_ErrorCode( {|| SetPRC() } ), 1102 )
   s_Check( 'No column: error 1102               ', s_ErrorCode( {|| SetPRC( 1 ) } ), 1102 )
   s_Check( 'String row: error 1102              ', s_ErrorCode( {|| SetPRC( "1", 2 ) } ), 1102 )
   s_Check( 'PRow() after the errors             ', PRow(), 7 )
   s_Check( 'PCol() after the errors             ', PCol(), 8 )

   SetPRC( 0, 0 )

   FErase( cFile )
   s_Check( 'The file is deleted                 ', File( cFile ), .F. )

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
