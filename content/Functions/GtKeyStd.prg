/*
 * $DOC$
 * $NAME$
 * GtKeyStd()
 *
 * $ONELINER$
 * Convert an extended key code to the classic key code of inkey.ch
 *
 * $SYNTAX$
 * GtKeyStd( nKey ) --> nStdKey
 *
 * $ARGUMENTS$
 * `nKey`: a key code as Inkey() returns it when `INKEY_EXT` is added to
 * the event mask. A classic key code is accepted too. The argument is
 * required.
 *
 * $RETURNS$
 * The classic key code of the key, the code that Inkey() returns for the
 * same key without `INKEY_EXT`. A classic code comes back unchanged.
 *
 * $DESCRIPTION$
 * With `INKEY_EXT` in the event mask Inkey() returns extended key codes,
 * which hold the key and the Shift, Ctrl, Alt and keypad flags apart.
 * GtKeyStd() turns such a code into one number of inkey.ch, for example
 * F1 with Ctrl into K_CTRL_F1. Inkey() does the same conversion itself
 * when the event mask has no `INKEY_EXT`. A program can read extended
 * codes and still compare with the K_ constants through GtKeyStd().
 *
 * The conversion:
 *
 * - a key that is not a character (KX_F1 to KX_PAUSE) gives the code with
 *   Alt when Alt was held, else the code with Ctrl, else the code with
 *   Shift, else the plain code. Alt wins over Ctrl, Ctrl+Alt+F1 gives
 *   K_ALT_F1. Where a key has no own code with a modifier, the plain code
 *   is used, for example Shift+Up gives K_UP.
 * - a key of the keypad with Ctrl or Alt gives the KP_ codes and the
 *   Ctrl codes of the keypad digits, for example Alt+Enter on the keypad
 *   gives KP_ALT_ENTER. The 5 of the keypad gives KP_CENTER, with Ctrl
 *   KP_CTRL_5 and with Shift the character "5" (53).
 * - an ASCII character with Alt or Ctrl gives the K_ALT_ or K_CTRL_ code,
 *   for example K_ALT_A or K_CTRL_A. Alt wins over Ctrl. When there is no
 *   such code, the character itself is returned.
 * - an ASCII character without Alt and Ctrl gives its code. Shift is
 *   already in the letter.
 * - a character beyond ASCII has no classic code. GtKeyStd() returns the
 *   extended code unchanged, so GtKeyChar() can still give its text.
 * - a mouse button or the mouse wheel gives its K_ code without the
 *   flags, for example K_LBUTTONDOWN.
 * - a move of the mouse gives K_MOUSEMOVE. The row and the column in the
 *   code are lost.
 * - an event of the window gives its K_ code, for example K_RESIZE.
 *
 * $NOTES$
 * Print Screen gives 0 unless Ctrl was held, then K_CTRL_PRTSCR. Pause
 * (KX_PAUSE) always gives 0. Inkey() without `INKEY_EXT` drops a key
 * whose classic code is 0, so these keys reach the program only with
 * `INKEY_EXT`.
 *
 * GtKeyStd() only reads the number. It does not need a screen driver and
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
 * GtKeyVal(), GtKeyMod(), GtKeyChar(), KeyPut()
 *
 * $DOCEND$
 */

#include "inkey.ch"

// Types of extended key codes
#define EXT_KEY          1
#define EXT_CHAR         2
#define EXT_UNICODE      3
#define EXT_MOUSEKEY     4
#define EXT_EVENT        6

PROCEDURE Main()

   LOCAL nCode

   s_Check( 'F1                                   ', GtKeyStd( s_KeyCode( EXT_KEY, 0, KX_F1 ) ), K_F1 )
   s_Check( 'Shift+F1                             ', GtKeyStd( s_KeyCode( EXT_KEY, KF_SHIFT, KX_F1 ) ), K_SH_F1 )
   s_Check( 'Ctrl+F1                              ', GtKeyStd( s_KeyCode( EXT_KEY, KF_CTRL, KX_F1 ) ), K_CTRL_F1 )
   s_Check( 'Alt+F1                               ', GtKeyStd( s_KeyCode( EXT_KEY, KF_ALT, KX_F1 ) ), K_ALT_F1 )
   s_Check( 'Ctrl+Alt+F1: Alt wins                ', GtKeyStd( s_KeyCode( EXT_KEY, KF_CTRL + KF_ALT, KX_F1 ) ), K_ALT_F1 )
   s_Check( 'Shift+Up is K_UP                     ', GtKeyStd( s_KeyCode( EXT_KEY, KF_SHIFT, KX_UP ) ), K_UP )
   s_Check( 'Ctrl+Left                            ', GtKeyStd( s_KeyCode( EXT_KEY, KF_CTRL, KX_LEFT ) ), K_CTRL_LEFT )
   s_Check( 'Alt+Enter                            ', GtKeyStd( s_KeyCode( EXT_KEY, KF_ALT, KX_ENTER ) ), K_ALT_ENTER )
   s_Check( 'Alt+Enter of the keypad              ', GtKeyStd( s_KeyCode( EXT_KEY, KF_ALT + KF_KEYPAD, KX_ENTER ) ), KP_ALT_ENTER )
   s_Check( 'Keypad 5                             ', GtKeyStd( s_KeyCode( EXT_KEY, KF_KEYPAD, KX_CENTER ) ), KP_CENTER )
   s_Check( 'Ctrl+keypad 5                        ', GtKeyStd( s_KeyCode( EXT_KEY, KF_CTRL + KF_KEYPAD, KX_CENTER ) ), KP_CTRL_5 )
   s_Check( 'Shift+keypad 5 is "5"                ', GtKeyStd( s_KeyCode( EXT_KEY, KF_SHIFT + KF_KEYPAD, KX_CENTER ) ), Asc( "5" ) )
   s_Check( 'Print Screen gives 0                 ', GtKeyStd( s_KeyCode( EXT_KEY, 0, KX_PRTSCR ) ), 0 )
   s_Check( 'Ctrl+Print Screen                    ', GtKeyStd( s_KeyCode( EXT_KEY, KF_CTRL, KX_PRTSCR ) ), K_CTRL_PRTSCR )
   s_Check( 'Pause gives 0                        ', GtKeyStd( s_KeyCode( EXT_KEY, 0, KX_PAUSE ) ), 0 )

   s_Check( 'Character a                          ', GtKeyStd( s_KeyCode( EXT_CHAR, 0, Asc( "a" ) ) ), Asc( "a" ) )
   s_Check( 'Shift+A                              ', GtKeyStd( s_KeyCode( EXT_CHAR, KF_SHIFT, Asc( "A" ) ) ), Asc( "A" ) )
   s_Check( 'Alt+a                                ', GtKeyStd( s_KeyCode( EXT_CHAR, KF_ALT, Asc( "a" ) ) ), K_ALT_A )
   s_Check( 'Ctrl+a                               ', GtKeyStd( s_KeyCode( EXT_CHAR, KF_CTRL, Asc( "a" ) ) ), K_CTRL_A )
   s_Check( 'Ctrl+Alt+a: Alt wins                 ', GtKeyStd( s_KeyCode( EXT_CHAR, KF_CTRL + KF_ALT, Asc( "a" ) ) ), K_ALT_A )
   s_Check( 'Alt+! has no code, stays "!"         ', GtKeyStd( s_KeyCode( EXT_CHAR, KF_ALT, Asc( "!" ) ) ), Asc( "!" ) )

   nCode := s_KeyCode( EXT_UNICODE, 0, 261 )
   s_Check( 'U+0105 stays an extended code        ', GtKeyStd( nCode ), nCode )
   nCode := s_BigChar( 0, 128512 )
   s_Check( 'U+1F600 stays an extended code       ', GtKeyStd( nCode ), nCode )

   s_Check( 'Shift+left mouse button              ', GtKeyStd( s_KeyCode( EXT_MOUSEKEY, KF_SHIFT, K_LBUTTONDOWN ) ), K_LBUTTONDOWN )
   s_Check( 'Mouse wheel forward                  ', GtKeyStd( s_KeyCode( EXT_MOUSEKEY, 0, K_MWFORWARD ) ), K_MWFORWARD )
   s_Check( 'Mouse position is K_MOUSEMOVE        ', GtKeyStd( s_MousePos( 10, 5 ) ), K_MOUSEMOVE )
   s_Check( 'Resize event                         ', GtKeyStd( s_KeyCode( EXT_EVENT, 0, K_RESIZE ) ), K_RESIZE )

   s_Check( 'Classic K_F1 unchanged               ', GtKeyStd( K_F1 ), K_F1 )
   s_Check( 'Classic K_ALT_A unchanged            ', GtKeyStd( K_ALT_A ), K_ALT_A )
   s_Check( 'Classic K_CTRL_F1 unchanged          ', GtKeyStd( K_CTRL_F1 ), K_CTRL_F1 )
   s_Check( 'No key gives 0                       ', GtKeyStd( 0 ), 0 )

   s_Check( 'Argument error 1102: missing nKey    ', s_ErrorCode( {|| GtKeyStd() } ), 1102 )
   s_Check( 'Argument error 1102: NIL             ', s_ErrorCode( {|| GtKeyStd( NIL ) } ), 1102 )
   s_Check( 'Argument error 1102: string          ', s_ErrorCode( {|| GtKeyStd( "A" ) } ), 1102 )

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
