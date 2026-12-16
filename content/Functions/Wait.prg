/*
 * $DOC$
 * $NAME$
 * Wait()
 *
 * $ONELINER$
 * Wait for a key and return the character it types
 *
 * $SYNTAX$
 * Wait( [xPrompt] ) --> cKey
 *
 * $ARGUMENTS$
 * `xPrompt`: the text shown before the wait. Wait() starts a new line and
 * shows the prompt the way QOut() shows it, so a value of any type is
 * allowed. More arguments are shown too, separated by spaces. Without
 * `xPrompt` or with `NIL` Wait() starts a new line and shows the text
 * `Press any key to continue...`.
 *
 * $RETURNS$
 * The character that the key types, as a UTF-8 string. `Chr( 0 )`, a
 * string of one byte, for a key that types no character.
 *
 * $DESCRIPTION$
 * Wait() shows the prompt and takes one key from the keyboard buffer. It
 * waits with no time limit. When the key types a character, Wait() shows
 * it after the prompt and returns it. A character above 127 is returned
 * with all its UTF-8 bytes. The cursor stays after the character, Wait()
 * does not start a new line at the end.
 *
 * Esc, Enter, Tab, Backspace, the function keys and the cursor keys type
 * no character. A key held with Ctrl or Alt types nothing, unless it gives
 * a character above 127. For these keys Wait() shows nothing and returns
 * `Chr( 0 )`. Esc has no other meaning.
 *
 * Mouse events and window events are taken from the buffer and lost,
 * Wait() goes on waiting for a key. Only one key is taken, the next keys
 * stay in the buffer.
 *
 * Wait() does not run the blocks of SetKey(). A key with a SetKey() block
 * is returned like any other key.
 *
 * The WAIT command calls Wait():
 *
 * - `WAIT` waits with the default prompt.
 * - `WAIT xPrompt` waits with the given prompt.
 * - `WAIT TO var` and `WAIT xPrompt TO var` store the result in `var`.
 *
 * $NOTES$
 * Wait() needs a screen driver. Without one it raises error 1901. It does
 * not check its arguments and raises no argument error.
 *
 * A given prompt goes where the output of QOut() goes: to the screen with
 * SET CONSOLE ON, and to the alternate file and the printer when they are
 * set. The default prompt and the typed character go to the screen only,
 * also with SET CONSOLE OFF.
 *
 * The example cannot wait for keys the user presses. It puts the key with
 * KEYBOARD or KeyPut() before each call. KEYBOARD replaces all waiting
 * keys, so it comes first and KeyPut() adds keys after its text.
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
 * Accept(), Inkey(), Keyboard(), KeyPut(), QOut(), SetKey(), Alert()
 *
 * $DOCEND$
 */

#include "inkey.ch"
// WAIT and KEYBOARD are commands of std.ch
#include "std.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cKey
   LOCAL lRan := .F.

   // A key that types a character
   KEYBOARD "y"
   s_Check( 'The key "y"                          ', Wait( "Continue? " ), "y" )

   // The default prompt
   KEYBOARD "n"
   s_Check( 'Wait() with the default prompt       ', Wait(), "n" )
   KEYBOARD "m"
   s_Check( 'Wait( NIL ) with the default prompt  ', Wait( NIL ), "m" )

   // Keys that type no character give Chr( 0 )
   KEYBOARD ""
   KeyPut( K_ESC )
   cKey := Wait( "Press a key " )
   s_Check( 'Esc gives Chr( 0 )                   ', cKey, Chr( 0 ) )
   s_Check( 'a string of one byte                 ', Len( cKey ), 1 )
   KeyPut( K_ENTER )
   s_Check( 'Enter gives Chr( 0 )                 ', Wait( "Press a key " ), Chr( 0 ) )
   KeyPut( K_F1 )
   s_Check( 'F1 gives Chr( 0 )                    ', Wait( "Press a key " ), Chr( 0 ) )

   // A UTF-8 character
   KEYBOARD "ą"
   s_Check( 'The key "ą"                          ', Wait( "Press a key " ), "ą" )

   // Only one key is taken
   KEYBOARD "ab"
   s_Check( 'Wait() takes "a"                     ', Wait( "Press a key " ), "a" )
   s_Check( '"b" stays in the buffer              ', Inkey(), Asc( "b" ) )

   // A mouse event is lost, Wait() goes on to the key
   KEYBOARD ""
   KeyPut( K_LBUTTONDOWN )
   KeyPut( "k" )
   s_Check( 'A click is skipped                   ', Wait( "Press a key " ), "k" )

   // SetKey() blocks do not run
   SetKey( K_F2, {|| lRan := .T. } )
   KeyPut( K_F2 )
   s_Check( 'F2 gives Chr( 0 )                    ', Wait( "Press a key " ), Chr( 0 ) )
   s_Check( 'and the SetKey() block did not run   ', lRan, .F. )
   SetKey( K_F2, NIL )

   // The WAIT command
   KEYBOARD "w"
   WAIT TO cKey
   s_Check( 'WAIT TO cKey                         ', cKey, "w" )
   KEYBOARD "v"
   WAIT "Press a key " TO cKey
   s_Check( 'WAIT "Press a key " TO cKey          ', cKey, "v" )

   // A prompt of any type is allowed
   KEYBOARD "z"
   s_Check( 'A number as prompt: no error         ', s_ErrorCode( {|| Wait( 2026 ) } ), 0 )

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
