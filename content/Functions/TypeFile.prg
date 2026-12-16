/*
 * $DOC$
 * $NAME$
 * TypeFile()
 *
 * $ONELINER$
 * Display the contents of a file, as the TYPE command does
 *
 * $SYNTAX$
 * TypeFile( cFile, [lPrint] ) --> NIL
 *
 * $ARGUMENTS$
 * `cFile`: the name of the file to display. A name without a directory is
 * looked for in the SET DEFAULT directory, or in the current directory when
 * SET DEFAULT is empty. SET PATH is not used.
 *
 * `lPrint`: .T. writes the text to the printer too, also when SET PRINTER
 * is OFF. .F., NIL or omission leaves the printer to SET PRINTER.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * TypeFile() reads the whole file into memory and writes it as QOut() would
 * write one string: first a new line (Chr( 13 ) + Chr( 10 ) under Windows,
 * Chr( 10 ) under Linux), then the bytes of the file unchanged. No new line
 * is added after the text, and the line ends inside the file are written as
 * they are.
 *
 * Like QOut(), the text goes to the screen when SET CONSOLE is ON, to the
 * SET ALTERNATE and SET EXTRA files when they are active, and to the
 * printer when SET PRINTER is ON or `lPrint` is .T.
 *
 * TypeFile() is the function behind the TYPE command. TYPE `file` TO PRINTER
 * turns SET PRINTER ON for the call and restores it afterwards. TYPE `file`
 * TO FILE `target` also copies the file to `target`, a target name without
 * an extension gets ".txt" and one without a directory goes to the SET
 * DEFAULT directory. When the copy fails, TYPE raises error 2018 if `file`
 * does not exist and error 2013 otherwise.
 *
 * $NOTES$
 * `lPrint` does not turn off the other places of the text. To print only,
 * use SET CONSOLE OFF before the call. SET PRINTER is the same after the
 * call as before. A printer that cannot be written to raises error 2014,
 * then SET PRINTER goes OFF.
 *
 * When the file cannot be read, nothing is written and no runtime error is
 * raised. FError(), called right after the function, returns the error of
 * the system, and 0 after success.
 *
 * `cFile` that is missing or not a string raises argument error 1102. So
 * does `lPrint` that is neither logical nor NIL. The example calls the
 * function with such values on purpose. s_ErrorCode() catches the error so
 * that the example continues. A missing or different error is reported as
 * ERROR. Checks titled Expected exercise failure paths on purpose.
 *
 * The example turns the console off with Set( _SET_CONSOLE, .F. ) and
 * catches the text in an alternate file of Set( _SET_ALTFILE ), so that it
 * can be compared. Printer output is sent to a file with
 * Set( _SET_PRINTFILE ), so the example never reaches a real printer.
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
 * QOut(), MemoRead(), FileLoad(), FileCopy(), FError()
 *
 * $DOCEND$
 */

#include "set.ch"

PROCEDURE Main()

   LOCAL cText := "First line" + Chr( 13 ) + Chr( 10 ) + "Second line"
   LOCAL cFile := "xdev-doc-typefile-source.txt"
   LOCAL cMissing := "xdev-doc-typefile-missing.txt"
   LOCAL cCapture := "xdev-doc-typefile-capture.txt"
   LOCAL cPrinter := "xdev-doc-typefile-printer.prn"
   LOCAL xResult := "not called"
   LOCAL nError := -1
   LOCAL cOutput
   LOCAL cQOut

   s_Fixture( cFile, cText )

   // Printer output goes to a file, never to a real printer
   Set( _SET_PRINTFILE, cPrinter )

   cQOut := s_Captured( {|| QOut( cText ) }, cCapture )
   cOutput := s_Captured( {|| xResult := TypeFile( cFile ), nError := FError() }, cCapture )
   s_Check( 'Return value', xResult, NIL )
   s_Check( 'Success', nError, 0 )
   s_Check( 'Same as QOut() of the text', cOutput, cQOut )
   s_Check( 'New line first', cOutput == Chr( 13 ) + Chr( 10 ) + cText .OR. cOutput == Chr( 10 ) + cText, .T. )

   // With lPrint the text goes to the printer too
   cOutput := s_Captured( {|| TypeFile( cFile, .T. ) }, cCapture )
   s_Check( 'lPrint: same text', cOutput, cQOut )
   s_Check( 'lPrint: SET PRINTER stays OFF', Set( _SET_PRINTER ), .F. )
   Set( _SET_PRINTFILE, "" )
   s_Check( 'lPrint: printed once', FileLoad( cPrinter ), cQOut )

   // A missing file writes nothing and raises no error
   FErase( cMissing )
   xResult := "not called"
   cOutput := s_Captured( {|| xResult := TypeFile( cMissing ), nError := FError() }, cCapture )
   s_Check( 'Missing file return', xResult, NIL )
   s_Check( 'Missing file writes nothing', cOutput, "" )
   s_Check( 'Expected I/O error', nError != 0, .T. )

   s_Check( 'Expected argument error: number', s_ErrorCode( {|| TypeFile( 1 ) } ), 1102 )
   s_Check( 'Expected argument error: lPrint', s_ErrorCode( {|| TypeFile( cFile, "Y" ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| TypeFile() } ), 1102 )

   FErase( cFile )
   FErase( cCapture )
   FErase( cPrinter )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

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

STATIC PROCEDURE s_Fixture( cFile, cData )

   IF ! FileSave( cFile, cData )
      QOut( "Create " + cFile + ": ERROR" )
   ENDIF

RETURN

// Run bAction with the console off and return what it wrote to the alternate file
STATIC FUNCTION s_Captured( bAction, cCapture )

   Set( _SET_CONSOLE, .F. )
   Set( _SET_ALTFILE, cCapture )
   Set( _SET_ALTERNATE, .T. )
   Eval( bAction )
   Set( _SET_ALTERNATE, .F. )
   Set( _SET_ALTFILE, "" )
   Set( _SET_CONSOLE, .T. )

RETURN FileLoad( cCapture )
