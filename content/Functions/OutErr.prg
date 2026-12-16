/*
 * $DOC$
 * $NAME$
 * OutErr()
 *
 * $ONELINER$
 * Write values to the standard error stream
 *
 * $SYNTAX$
 * OutErr( [xValue1, ..., xValueN] ) --> NIL
 *
 * $ARGUMENTS$
 * `xValue1, ..., xValueN`: the values to write, of any type.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * OutErr() writes the values to the standard error stream of the
 * process, separated by one space. It writes no line end, before or after
 * the values. A program adds Eol() or Chr( 10 ) when it wants a new line.
 * Without arguments OutErr() writes nothing.
 *
 * The values are written as QOut() and OutStd() write them: a string as
 * it is, a number without leading spaces, a date in the SET DATE format,
 * a logical value as `.T.` or `.F.`, NIL as `NIL`, an array as
 * `<ARRAY n>`, a code block as `<BLOCK>`. With SET FIXED ON numbers are
 * written as Transform( nValue, "" ) writes them.
 *
 * Where the text goes:
 *
 * - Without a screen driver it goes to the standard error stream.
 * - With a screen driver GtSetStdErrConsole() decides. After
 *   GtSetStdErrConsole( .F. ) the text goes to the standard error stream
 *   and the screen does not change. After GtSetStdErrConsole( .T. ) the
 *   text is written on the screen at the cursor, as the text of QQOut(),
 *   and moves the cursor. GtIsStdErrConsole() returns the setting.
 *
 * GtSetStdOutConsole() does not change OutErr(). It is the setting of
 * OutStd().
 *
 * When the text goes to the stream, the stream is flushed after each
 * call. The standard error stream can be redirected apart from the
 * standard output, for example with `program 2> errors.txt`, so messages
 * of OutErr() do not mix with the data of OutStd().
 *
 * OutErr() does not depend on SET CONSOLE. Its text never goes to the
 * files of SET ALTERNATE and SET EXTRA or to the printer of SET PRINTER.
 *
 * $NOTES$
 * OutErr() raises no error, it takes values of any type. It needs no
 * screen driver.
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
 * OutStd(), QOut(), QQOut(), GtSetStdErrConsole(), GtIsStdErrConsole(), Transform()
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

   // The alternate file is a file in the current directory
   LOCAL cFile := "outerr_doc_test.txt"
   LOCAL lOldErr := GtIsStdErrConsole()
   LOCAL lOldOut := GtIsStdOutConsole()
   LOCAL xResult, cText, nCode
   LOCAL nCol1, nCol2, nCol3, nCol4, nCol5, nCol6

   Scroll()

   // OutErr() writes on the screen, OutStd() to its stream
   GtSetStdErrConsole( .T. )
   GtSetStdOutConsole( .F. )

   // "abc 42 .T. NIL" has 14 characters
   SetPos( 17, 0 )
   xResult := OutErr( "abc", 42, .T., NIL )
   nCol1 := Col()

   // Without arguments nothing is written
   SetPos( 18, 5 )
   OutErr()
   nCol2 := Col()

   // OutStd() does not follow the setting of OutErr(): the cursor stays
   SetPos( 19, 5 )
   OutStd( "to the standard output stream" )
   nCol3 := Col()

   // SET CONSOLE OFF does not stop OutErr()
   Set( _SET_CONSOLE, .F. )
   SetPos( 20, 0 )
   OutErr( "xyz" )
   nCol4 := Col()
   Set( _SET_CONSOLE, .T. )

   // The text of OutErr() does not go to the file of SET ALTERNATE
   Set( _SET_ALTFILE, cFile )
   Set( _SET_ALTERNATE, .T. )
   SetPos( 21, 0 )
   OutErr( "not in the file" )
   nCol5 := Col()
   Set( _SET_ALTERNATE, .F. )
   Set( _SET_ALTFILE, "" )
   cText := MemoRead( cFile )
   FErase( cFile )

   // An array and a code block raise no error: "<ARRAY 2> <BLOCK>"
   SetPos( 22, 0 )
   nCode := s_ErrorCode( {|| OutErr( { 1, 2 }, {|| 1 } ) } )
   nCol6 := Col()

   GtSetStdErrConsole( lOldErr )
   GtSetStdOutConsole( lOldOut )
   SetPos( 0, 0 )

   s_Check( 'OutErr() gives NIL                   ', xResult, NIL )
   s_Check( 'Col() after "abc 42 .T. NIL"         ', nCol1, 14 )
   s_Check( 'Col() after OutErr() without values  ', nCol2, 5 )
   s_Check( 'OutStd() did not move the cursor     ', nCol3, 5 )
   s_Check( 'Col() with SET CONSOLE OFF           ', nCol4, 3 )
   s_Check( 'Col() after "not in the file"        ', nCol5, 15 )
   s_Check( 'Nothing in the alternate file        ', cText, "" )
   s_Check( 'The file is deleted                  ', File( cFile ), .F. )
   s_Check( 'An array and a block: no error       ', nCode, 0 )
   s_Check( 'Col() after "<ARRAY 2> <BLOCK>"      ', nCol6, 17 )
   s_Check( 'The settings are restored            ', GtIsStdErrConsole() == lOldErr .AND. GtIsStdOutConsole() == lOldOut, .T. )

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
