/*
 * $DOC$
 * $NAME$
 * __Eject()
 *
 * $ONELINER$
 * Start a new page on the printer, the command EJECT
 *
 * $SYNTAX$
 * __Eject() --> NIL
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * __Eject() writes a form feed, Chr( 12 ), and a carriage return,
 * Chr( 13 ), to the printer. The printer starts a new page. PRow() and
 * PCol() become 0.
 *
 * The command EJECT of std.ch calls __Eject().
 *
 * __Eject() always writes to the printer. It does not look at SET DEVICE
 * or at SET PRINTER ON and OFF.
 *
 * The printer is the file of SET PRINTER TO. Without one __Eject() opens
 * the printer port of the system.
 *
 * The screen and its cursor do not change.
 *
 * $NOTES$
 * __Eject() needs no screen driver.
 *
 * Arguments are ignored.
 *
 * When the printer cannot be opened, __Eject() raises error 2014. Before
 * the error SET PRINTER goes off and SET DEVICE goes back to the screen.
 *
 * The example sends nothing to a real printer: SET PRINTER TO sends the
 * output to a file in the current directory, and the example deletes the
 * file at the end.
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
 * PRow(), PCol(), SetPRC(), DevPos(), DevOut()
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
   LOCAL cFile := "eject_doc_test.prn"
   LOCAL xResult, cText, cExpected, lCursor, nRowBefore, nColBefore
   LOCAL nPrnRow1, nPrnCol1, nPrnRow2, nPrnCol2, nPrnRow3, nPrnCol3, nError

   Scroll()
   SetPos( 0, 0 )

   Set( _SET_PRINTFILE, cFile )
   Set( _SET_DEVICE, "PRINTER" )
   SetPRC( 0, 0 )

   // Two lines, then a new page
   DevOut( "AB" + Chr( 10 ) + "CD" )
   nRowBefore := Row()
   nColBefore := Col()
   xResult := __Eject()
   lCursor := Row() == nRowBefore .AND. Col() == nColBefore
   nPrnRow1 := PRow()
   nPrnCol1 := PCol()

   // The command EJECT calls __Eject()
   DevOut( "E" )
   EJECT
   nPrnRow2 := PRow()
   nPrnCol2 := PCol()

   // With SET DEVICE TO SCREEN __Eject() still writes to the printer
   Set( _SET_DEVICE, "SCREEN" )
   SetPRC( 3, 9 )
   __Eject()
   nPrnRow3 := PRow()
   nPrnCol3 := PCol()

   // An argument is ignored, no error
   nError := s_ErrorCode( {|| __Eject( "x" ) } )

   Set( _SET_PRINTFILE, "" )
   SetPRC( 0, 0 )

   cText := MemoRead( cFile )
   cExpected := "AB" + Chr( 10 ) + "CD" + Chr( 12 ) + Chr( 13 ) + "E" + Chr( 12 ) + Chr( 13 ) + Replicate( Chr( 12 ) + Chr( 13 ), 2 )
   FErase( cFile )

   s_Check( '__Eject() gives NIL                  ', xResult, NIL )
   s_Check( 'The cursor of the screen stays       ', lCursor, .T. )
   s_Check( 'PRow() after __Eject()               ', nPrnRow1, 0 )
   s_Check( 'PCol() after __Eject()               ', nPrnCol1, 0 )
   s_Check( 'PRow() after EJECT                   ', nPrnRow2, 0 )
   s_Check( 'PCol() after EJECT                   ', nPrnCol2, 0 )
   s_Check( 'Device screen: PRow() is 0           ', nPrnRow3, 0 )
   s_Check( 'Device screen: PCol() is 0           ', nPrnCol3, 0 )
   s_Check( 'An argument: no error                ', nError, 0 )
   s_Check( 'The text of the file                 ', cText, cExpected )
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
