/*
 * $DOC$
 * $NAME$
 * Accept()
 *
 * $ONELINER$
 * Read a line of text from the keyboard
 *
 * $SYNTAX$
 * Accept( [xPrompt] ) --> cString
 *
 * $ARGUMENTS$
 * `xPrompt`: the text shown before the input. Accept() starts a new line
 * and shows the prompt the way QOut() shows it, so a value of any type is
 * allowed. More arguments are shown too, separated by spaces. Without
 * arguments Accept() shows nothing and does not start a new line. `NIL`
 * passed as the argument is shown as the text NIL.
 *
 * $RETURNS$
 * The typed text without the Enter key. An empty string when only Enter
 * was pressed.
 *
 * $DESCRIPTION$
 * Accept() takes keys from the keyboard buffer until Enter comes. It waits
 * with no time limit. Each key that types a character adds it to the text
 * and shows it at the cursor. Backspace and Left remove the last character
 * from the text and erase it on the screen. On an empty text they do
 * nothing. Enter ends the input and is not shown. The cursor stays after
 * the text, Accept() does not start a new line at the end.
 *
 * All other keys are ignored: Esc, Tab, the function keys and the cursor
 * keys other than Left. Esc does not cancel the input. A key held with
 * Ctrl or Alt types nothing, unless it gives a character above 127. Mouse
 * events and window events are taken from the buffer and lost.
 *
 * The text is UTF-8. A character above 127 is kept with all its bytes, and
 * Backspace removes the whole character. The text holds at most 255 bytes.
 * Characters beyond this limit are ignored and not shown.
 *
 * Accept() does not run the blocks of SetKey(). A key with a SetKey()
 * block is treated like any other key.
 *
 * The ACCEPT command calls Accept():
 *
 * - `ACCEPT TO var` reads a line without a prompt.
 * - `ACCEPT xPrompt TO var` shows the prompt first. A prompt that is `NIL`
 *   is not passed on, so no text NIL and no new line appear.
 *
 * $NOTES$
 * Accept() needs a screen driver. Without one it raises error 1901. It
 * does not check its arguments and raises no argument error.
 *
 * The prompt goes where the output of QOut() goes: to the screen with SET
 * CONSOLE ON, and to the alternate file and the printer when they are set.
 * The typed characters go to the screen only.
 *
 * The example cannot wait for keys the user presses. It puts the keys with
 * KEYBOARD and KeyPut() before each call. KEYBOARD replaces all waiting
 * keys, so it comes first and KeyPut() adds the other keys after its text.
 * s_ErrorCode() shows that a number as the prompt raises no error.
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
 * Wait(), Inkey(), Keyboard(), KeyPut(), QOut(), SetKey()
 *
 * $DOCEND$
 */

#include "inkey.ch"
// ACCEPT and KEYBOARD are commands of std.ch
#include "std.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cText
   LOCAL lRan := .F.

   // Enter ends the input and is not part of the text
   KEYBOARD "abc"
   KeyPut( K_ENTER )
   s_Check( 'The typed text "abc"                 ', Accept( "Name: " ), "abc" )

   KEYBOARD ""
   KeyPut( K_ENTER )
   s_Check( 'Only Enter gives an empty string     ', Accept( "Name: " ), "" )

   // Backspace and Left remove the last character
   KEYBOARD "abcd"
   KeyPut( K_BS )
   KeyPut( K_ENTER )
   s_Check( 'Backspace removes "d"                ', Accept( "Name: " ), "abc" )

   KEYBOARD "abcd"
   KeyPut( K_LEFT )
   KeyPut( K_LEFT )
   KeyPut( K_ENTER )
   s_Check( 'Left twice removes "cd"              ', Accept( "Name: " ), "ab" )

   KEYBOARD ""
   KeyPut( K_BS )
   KeyPut( "x" )
   KeyPut( K_ENTER )
   s_Check( 'Backspace on an empty text           ', Accept( "Name: " ), "x" )

   // Esc, function keys and mouse events are ignored
   KEYBOARD "ab"
   KeyPut( K_ESC )
   KeyPut( K_F1 )
   KeyPut( K_LBUTTONDOWN )
   KeyPut( "c" )
   KeyPut( K_ENTER )
   s_Check( 'Esc, F1 and a click are ignored      ', Accept( "Name: " ), "abc" )

   // A UTF-8 character is removed as a whole
   KEYBOARD "zażółć"
   KeyPut( K_BS )
   KeyPut( K_ENTER )
   s_Check( 'Backspace removes "ć"                ', Accept( "Name: " ), "zażół" )

   // Without a prompt
   KEYBOARD "no prompt"
   KeyPut( K_ENTER )
   s_Check( 'Accept() without a prompt            ', Accept(), "no prompt" )

   // SetKey() blocks do not run
   SetKey( K_F2, {|| lRan := .T. } )
   KEYBOARD "f"
   KeyPut( K_F2 )
   KeyPut( K_ENTER )
   s_Check( 'F2 is ignored                        ', Accept( "Name: " ), "f" )
   s_Check( 'and the SetKey() block did not run   ', lRan, .F. )
   SetKey( K_F2, NIL )

   // The ACCEPT command
   KEYBOARD "xyz"
   KeyPut( K_ENTER )
   ACCEPT "Text: " TO cText
   s_Check( 'ACCEPT "Text: " TO cText             ', cText, "xyz" )

   KEYBOARD "uvw"
   KeyPut( K_ENTER )
   ACCEPT TO cText
   s_Check( 'ACCEPT TO cText                      ', cText, "uvw" )

   // A prompt of any type is allowed
   KEYBOARD ""
   KeyPut( K_ENTER )
   s_Check( 'A number as prompt: no error         ', s_ErrorCode( {|| Accept( 2026 ) } ), 0 )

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
