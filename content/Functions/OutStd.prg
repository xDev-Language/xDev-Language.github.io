/*
 * $DOC$
 * $NAME$
 * OutStd()
 *
 * $ONELINER$
 * Write values to the standard output stream
 *
 * $SYNTAX$
 * OutStd( [xValue1, ..., xValueN] ) --> NIL
 *
 * $ARGUMENTS$
 * `xValue1, ..., xValueN`: the values to write, of any type.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * OutStd() writes the values to the standard output stream of the
 * process, separated by one space. It writes no line end, before or after
 * the values. A program adds Eol() or Chr( 10 ) when it wants a new line.
 * Without arguments OutStd() writes nothing.
 *
 * The values are written as QOut() writes them:
 *
 * | Value | Written as |
 * |---|---|
 * | string | the text itself, without quotes |
 * | integer | all its digits, such as `42` |
 * | other number | up to 15 significant digits, such as `3.14` |
 * | date | in the SET DATE format |
 * | logical | `.T.` or `.F.` |
 * | NIL | `NIL` |
 * | array | `<ARRAY n>`, where n is the number of elements |
 * | object | the class name in angle brackets |
 * | code block | `<BLOCK>` |
 * | pointer | `<POINTER>` |
 *
 * Numbers are written without leading spaces. With SET FIXED ON they are
 * written as Transform( nValue, "" ) writes them, with leading spaces and
 * the decimals of SET DECIMALS.
 *
 * Where the text goes:
 *
 * - Without a screen driver it goes to the standard output stream.
 * - With a screen driver GtSetStdOutConsole() decides. After
 *   GtSetStdOutConsole( .F. ) the text goes to the standard output stream
 *   and the screen does not change. After GtSetStdOutConsole( .T. ) the
 *   text is written on the screen at the cursor, as the text of QQOut(),
 *   and moves the cursor. GtIsStdOutConsole() returns the setting.
 *
 * When the text goes to the stream, the stream is flushed after each
 * call. When the stream is redirected to a file or a pipe, for example
 * with `program > file.txt`, the text arrives there.
 *
 * OutStd() does not depend on SET CONSOLE. Its text never goes to the
 * files of SET ALTERNATE and SET EXTRA or to the printer of SET PRINTER.
 * OutErr() writes the same way to the standard error stream.
 *
 * $NOTES$
 * OutStd() raises no error, it takes values of any type. It needs no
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
 * OutErr(), QOut(), QQOut(), GtSetStdOutConsole(), GtIsStdOutConsole(), Transform()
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
   LOCAL cFile := "outstd_doc_test.txt"
   LOCAL lOld := GtIsStdOutConsole()
   LOCAL xResult, cText, nCode, nFixed
   LOCAL nCol1, nCol2, nCol3, nCol4, nCol5, nCol6

   Scroll()

   // The text of OutStd() is written on the screen from here on
   GtSetStdOutConsole( .T. )

   // "abc 42 .T. NIL" has 14 characters
   SetPos( 16, 0 )
   xResult := OutStd( "abc", 42, .T., NIL )
   nCol1 := Col()

   // A date in the SET DATE format
   SetPos( 17, 0 )
   OutStd( Date() )
   nCol2 := Col()

   // Without arguments nothing is written
   SetPos( 18, 5 )
   OutStd()
   nCol3 := Col()

   // SET CONSOLE OFF does not stop OutStd()
   Set( _SET_CONSOLE, .F. )
   SetPos( 19, 0 )
   OutStd( "xyz" )
   nCol4 := Col()
   Set( _SET_CONSOLE, .T. )

   // With SET FIXED ON a number is written as Transform() writes it
   Set( _SET_FIXED, .T. )
   nFixed := Len( Transform( 42, "" ) )
   SetPos( 20, 0 )
   OutStd( 42 )
   nCol5 := Col()
   Set( _SET_FIXED, .F. )

   // The text of OutStd() does not go to the file of SET ALTERNATE
   Set( _SET_ALTFILE, cFile )
   Set( _SET_ALTERNATE, .T. )
   SetPos( 21, 0 )
   OutStd( "not in the file" )
   Set( _SET_ALTERNATE, .F. )
   Set( _SET_ALTFILE, "" )
   cText := MemoRead( cFile )
   FErase( cFile )

   // An array and a code block raise no error: "<ARRAY 2> <BLOCK>"
   SetPos( 22, 0 )
   nCode := s_ErrorCode( {|| OutStd( { 1, 2 }, {|| 1 } ) } )
   nCol6 := Col()

   GtSetStdOutConsole( lOld )
   SetPos( 0, 0 )

   s_Check( 'OutStd() gives NIL                   ', xResult, NIL )
   s_Check( 'Col() after "abc 42 .T. NIL"         ', nCol1, 14 )
   s_Check( 'Col() after a date                   ', nCol2, Len( DToC( Date() ) ) )
   s_Check( 'Col() after OutStd() without values  ', nCol3, 5 )
   s_Check( 'Col() with SET CONSOLE OFF           ', nCol4, 3 )
   s_Check( 'Col() with SET FIXED ON              ', nCol5, nFixed )
   s_Check( 'Nothing in the alternate file        ', cText, "" )
   s_Check( 'The file is deleted                  ', File( cFile ), .F. )
   s_Check( 'An array and a block: no error       ', nCode, 0 )
   s_Check( 'Col() after "<ARRAY 2> <BLOCK>"      ', nCol6, 17 )
   s_Check( 'The setting is restored              ', GtIsStdOutConsole(), lOld )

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
