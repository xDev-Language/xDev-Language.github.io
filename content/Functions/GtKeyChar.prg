/*
 * $DOC$
 * $NAME$
 * GtKeyChar()
 *
 * $ONELINER$
 * Return the character that a key code types, as UTF-8 text
 *
 * $SYNTAX$
 * GtKeyChar( nKey ) --> cChar
 *
 * $ARGUMENTS$
 * `nKey`: a key code as Inkey() returns it, a classic code or an extended
 * code of an event mask with `INKEY_EXT`. The argument is required.
 *
 * $RETURNS$
 * The character of the key as a string in UTF-8, one character of 1 to 4
 * bytes. `""` when the key types no character.
 *
 * $DESCRIPTION$
 * GtKeyChar() tells what a key writes into a text. It is the way to add
 * a typed key to a string, also a letter beyond ASCII.
 *
 * For a classic key code, as Inkey() returns it without `INKEY_EXT`:
 *
 * - a code from 32 to 126 gives its ASCII character, for example 65
 *   gives "A".
 * - every other code gives `""`. These are the control codes from 0 to
 *   31, the code 127, the codes from 128 such as K_ALT_A, the negative
 *   codes such as K_F2, and the codes of the mouse and of events.
 *
 * For an extended key code:
 *
 * - a character typed without Ctrl and Alt gives the character. Shift
 *   does not matter, the code already holds the letter in the case it
 *   was typed.
 * - a character beyond ASCII gives the character also with Ctrl or Alt.
 *   A letter typed with AltGr therefore keeps its text.
 * - an ASCII character with Ctrl or Alt is first converted as by
 *   GtKeyStd(). Alt+a becomes K_ALT_A and Ctrl+a becomes K_CTRL_A, so
 *   both give `""`. A combination that has no classic code, for example
 *   Alt+!, keeps its character and gives "!".
 * - a key that is not a character (KX_ENTER, KX_F1, an arrow) is
 *   converted as by GtKeyStd() and gives a character only when the
 *   classic code is from 32 to 126. Shift with the 5 of the keypad gives
 *   "5". All other such keys give `""`.
 * - the codes of the mouse and of events give `""`.
 *
 * Inkey() without `INKEY_EXT` returns a character beyond ASCII as its
 * extended code, because there is no classic code for it. Text put with
 * KEYBOARD or KeyPut() comes the same way. So `GtKeyChar( Inkey() )` gives
 * the text of every typed character with any event mask.
 *
 * $NOTES$
 * GtKeyChar() only reads the number. It does not need a screen driver and
 * gives the same result with every driver.
 *
 * `nKey` that is missing or not a number raises argument error 1102.
 *
 * The example cannot wait for keys, so s_KeyCode(), s_BigChar() and
 * s_MousePos() build extended codes in the form that Inkey() returns. The
 * example also calls the function with invalid arguments on purpose.
 * These calls must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * inkey.ch
 *
 * $SEEALSO$
 * GtKeyStd(), GtKeyVal(), GtKeyMod(), Chr(), Asc(), KeyPut()
 *
 * $DOCEND$
 */

#include "inkey.ch"

// Types of extended key codes
#define EXT_KEY          1
#define EXT_CHAR         2
#define EXT_UNICODE      3
#define EXT_MOUSEKEY     4

PROCEDURE Main()

   LOCAL cText := ""
   LOCAL aKeys := {}
   LOCAL nIndex

   // Shift+Z, U+00F3, Enter, U+0142 and the classic code of "w"
   AAdd( aKeys, s_KeyCode( EXT_CHAR, KF_SHIFT, Asc( "Z" ) ) )
   AAdd( aKeys, s_KeyCode( EXT_UNICODE, 0, 243 ) )
   AAdd( aKeys, s_KeyCode( EXT_KEY, 0, KX_ENTER ) )
   AAdd( aKeys, s_KeyCode( EXT_UNICODE, 0, 322 ) )
   AAdd( aKeys, Asc( "w" ) )

   s_Check( 'Classic code 65 gives "A"            ', GtKeyChar( 65 ), "A" )
   s_Check( 'Classic code 32 gives a space        ', GtKeyChar( 32 ), " " )
   s_Check( 'Classic K_ENTER gives ""             ', GtKeyChar( K_ENTER ), "" )
   s_Check( 'Classic code 127 gives ""            ', GtKeyChar( 127 ), "" )
   s_Check( 'Classic K_ALT_A gives ""             ', GtKeyChar( K_ALT_A ), "" )
   s_Check( 'Classic K_F2 gives ""                ', GtKeyChar( K_F2 ), "" )
   s_Check( 'Classic K_LBUTTONDOWN gives ""       ', GtKeyChar( K_LBUTTONDOWN ), "" )
   s_Check( 'No key gives ""                      ', GtKeyChar( 0 ), "" )

   s_Check( 'Character a                          ', GtKeyChar( s_KeyCode( EXT_CHAR, 0, Asc( "a" ) ) ), "a" )
   s_Check( 'Shift+A keeps "A"                    ', GtKeyChar( s_KeyCode( EXT_CHAR, KF_SHIFT, Asc( "A" ) ) ), "A" )
   s_Check( 'Alt+a gives "" (it is K_ALT_A)       ', GtKeyChar( s_KeyCode( EXT_CHAR, KF_ALT, Asc( "a" ) ) ), "" )
   s_Check( 'Ctrl+a gives "" (it is K_CTRL_A)     ', GtKeyChar( s_KeyCode( EXT_CHAR, KF_CTRL, Asc( "a" ) ) ), "" )
   s_Check( 'Alt+! keeps "!"                      ', GtKeyChar( s_KeyCode( EXT_CHAR, KF_ALT, Asc( "!" ) ) ), "!" )
   s_Check( 'Letter U+0105                        ', GtKeyChar( s_KeyCode( EXT_UNICODE, 0, 261 ) ), "ą" )
   s_Check( 'AltGr letter U+0142 keeps its text   ', GtKeyChar( s_KeyCode( EXT_UNICODE, KF_CTRL + KF_ALT, 322 ) ), "ł" )
   s_Check( 'Euro sign U+20AC                     ', GtKeyChar( s_KeyCode( EXT_UNICODE, 0, 8364 ) ), "€" )
   s_Check( 'Character U+1F600                    ', GtKeyChar( s_BigChar( 0, 128512 ) ), "😀" )

   s_Check( 'Enter gives ""                       ', GtKeyChar( s_KeyCode( EXT_KEY, 0, KX_ENTER ) ), "" )
   s_Check( 'F1 gives ""                          ', GtKeyChar( s_KeyCode( EXT_KEY, 0, KX_F1 ) ), "" )
   s_Check( 'Shift+keypad 5 gives "5"             ', GtKeyChar( s_KeyCode( EXT_KEY, KF_SHIFT + KF_KEYPAD, KX_CENTER ) ), "5" )
   s_Check( 'Left mouse button gives ""           ', GtKeyChar( s_KeyCode( EXT_MOUSEKEY, 0, K_LBUTTONDOWN ) ), "" )
   s_Check( 'Mouse position gives ""              ', GtKeyChar( s_MousePos( 1, 1 ) ), "" )

   // Keys as they come one after another, the keys without a character add nothing
   FOR nIndex := 1 TO Len( aKeys )
      cText += GtKeyChar( aKeys[ nIndex ] )
   NEXT
   s_Check( 'Text of five keys                    ', cText, "Zółw" )

   s_Check( 'Argument error 1102: missing nKey    ', s_ErrorCode( {|| GtKeyChar() } ), 1102 )
   s_Check( 'Argument error 1102: NIL             ', s_ErrorCode( {|| GtKeyChar( NIL ) } ), 1102 )
   s_Check( 'Argument error 1102: string          ', s_ErrorCode( {|| GtKeyChar( "A" ) } ), 1102 )

RETURN

// An extended key code: the mark 1073741824, the type in the high byte, 8 bits of flags, then a 16 bit value
STATIC FUNCTION s_KeyCode( nType, nFlags, nValue )

RETURN 1073741824 + nType * 16777216 + nFlags * 65536 + nValue

// A character above U+FFFF: type 7, 3 bits of flags above a 21 bit value
STATIC FUNCTION s_BigChar( nFlags, nValue )

RETURN 1073741824 + 7 * 16777216 + nFlags * 2097152 + nValue

// A mouse position: type 5, the row in 12 bits above the column in 12 bits
STATIC FUNCTION s_MousePos( nCol, nRow )

RETURN 1073741824 + 5 * 16777216 + nRow * 4096 + nCol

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
