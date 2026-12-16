/*
 * $DOC$
 * $NAME$
 * GtKeyVal()
 *
 * $ONELINER$
 * Return the key of an extended key code without Shift, Ctrl and Alt
 *
 * $SYNTAX$
 * GtKeyVal( nKey ) --> nValue
 *
 * $ARGUMENTS$
 * `nKey`: a key code as Inkey() returns it when `INKEY_EXT` is added to
 * the event mask. A classic key code is accepted too. The argument is
 * required.
 *
 * $RETURNS$
 * The key alone, without the flags of the keys held with it:
 *
 * | Kind of nKey | Result |
 * |---|---|
 * | a key that is not a character | its KX_ number, for example KX_F1 |
 * | a character | the Unicode code of the character |
 * | a mouse button or the wheel | its K_ code, for example K_LBUTTONDOWN |
 * | a move of the mouse | K_MOUSEMOVE |
 * | an event of the window | its K_ code, for example K_RESIZE |
 * | a classic key code | the same code, unchanged |
 *
 * The constants are in inkey.ch.
 *
 * $DESCRIPTION$
 * An extended key code holds the key, the kind of the key and the flags
 * of Shift, Ctrl, Alt and the keypad. GtKeyVal() returns only the key.
 * Together with GtKeyMod(), which returns the flags, a program can test
 * a combination without the long list of K_ constants. Ctrl+F1, Alt+F1
 * and F1 all give KX_F1, and GtKeyMod() tells them apart.
 *
 * A character keeps the letter as it was typed. Alt+a gives 97, the code
 * of "a", and Shift+A gives 65. A character above U+FFFF gives its full
 * code, for example 128512 for U+1F600.
 *
 * The result does not tell the kind of the key. KX_F1 is 1 and KX_ENTER
 * is 26, the same numbers as the control characters 1 and 26. GtKeyStd()
 * of the same code keeps them apart: it gives K_F1 for F1 and K_ENTER for
 * Enter. Use GtKeyStd() where the kind of the key matters.
 *
 * $NOTES$
 * GtKeyVal() only reads the number. It does not need a screen driver and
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
 * GtKeyMod(), GtKeyStd(), GtKeyChar(), GtIsShift(), GtIsCtrl(), GtIsAlt()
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

   s_Check( 'F1                                   ', GtKeyVal( s_KeyCode( EXT_KEY, 0, KX_F1 ) ), KX_F1 )
   s_Check( 'Ctrl+F1 is KX_F1                     ', GtKeyVal( s_KeyCode( EXT_KEY, KF_CTRL, KX_F1 ) ), KX_F1 )
   s_Check( 'Shift+Alt+Up is KX_UP                ', GtKeyVal( s_KeyCode( EXT_KEY, KF_SHIFT + KF_ALT, KX_UP ) ), KX_UP )
   s_Check( 'Keypad 5 is KX_CENTER                ', GtKeyVal( s_KeyCode( EXT_KEY, KF_KEYPAD, KX_CENTER ) ), KX_CENTER )

   s_Check( 'Alt+a is the code of "a"             ', GtKeyVal( s_KeyCode( EXT_CHAR, KF_ALT, Asc( "a" ) ) ), Asc( "a" ) )
   s_Check( 'Shift+A is the code of "A"           ', GtKeyVal( s_KeyCode( EXT_CHAR, KF_SHIFT, Asc( "A" ) ) ), Asc( "A" ) )
   s_Check( 'Ctrl+a is the code of "a"            ', GtKeyVal( s_KeyCode( EXT_CHAR, KF_CTRL, Asc( "a" ) ) ), Asc( "a" ) )
   s_Check( 'U+0105 with Alt                      ', GtKeyVal( s_KeyCode( EXT_UNICODE, KF_ALT, 261 ) ), 261 )
   s_Check( 'U+1F600 with Ctrl                    ', GtKeyVal( s_BigChar( KF_CTRL, 128512 ) ), 128512 )

   s_Check( 'Shift+left mouse button              ', GtKeyVal( s_KeyCode( EXT_MOUSEKEY, KF_SHIFT, K_LBUTTONDOWN ) ), K_LBUTTONDOWN )
   s_Check( 'Mouse position is K_MOUSEMOVE        ', GtKeyVal( s_MousePos( 10, 5 ) ), K_MOUSEMOVE )
   s_Check( 'Resize event                         ', GtKeyVal( s_KeyCode( EXT_EVENT, 0, K_RESIZE ) ), K_RESIZE )

   // The key and the flags taken apart
   nCode := s_KeyCode( EXT_KEY, KF_CTRL + KF_SHIFT, KX_F5 )
   s_Check( 'Ctrl+Shift+F5 taken apart            ', GtKeyVal( nCode ) == KX_F5 .AND. GtKeyMod( nCode ) == KF_CTRL + KF_SHIFT, .T. )

   // The number alone does not tell the kind of the key
   s_Check( 'KX_ENTER equals the character 26     ', GtKeyVal( s_KeyCode( EXT_KEY, 0, KX_ENTER ) ), GtKeyVal( s_KeyCode( EXT_CHAR, 0, 26 ) ) )

   s_Check( 'Classic K_F1 unchanged               ', GtKeyVal( K_F1 ), K_F1 )
   s_Check( 'Classic K_ALT_A unchanged            ', GtKeyVal( K_ALT_A ), K_ALT_A )
   s_Check( 'Classic K_LBUTTONDOWN unchanged      ', GtKeyVal( K_LBUTTONDOWN ), K_LBUTTONDOWN )
   s_Check( 'No key gives 0                       ', GtKeyVal( 0 ), 0 )

   s_Check( 'Argument error 1102: missing nKey    ', s_ErrorCode( {|| GtKeyVal() } ), 1102 )
   s_Check( 'Argument error 1102: NIL             ', s_ErrorCode( {|| GtKeyVal( NIL ) } ), 1102 )
   s_Check( 'Argument error 1102: string          ', s_ErrorCode( {|| GtKeyVal( "A" ) } ), 1102 )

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
