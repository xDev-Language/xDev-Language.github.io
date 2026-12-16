/*
 * $DOC$
 * $NAME$
 * GtKeyMod()
 *
 * $ONELINER$
 * Return the Shift, Ctrl, Alt and keypad flags of an extended key code
 *
 * $SYNTAX$
 * GtKeyMod( nKey ) --> nFlags
 *
 * $ARGUMENTS$
 * `nKey`: a key code as Inkey() returns it when `INKEY_EXT` is added to
 * the event mask. The argument is required.
 *
 * $RETURNS$
 * The sum of the flags stored in the key code, or 0:
 *
 * | Constant | Value | Meaning |
 * |---|---|---|
 * | KF_SHIFT | 1 | Shift was held with the key |
 * | KF_CTRL | 2 | Ctrl was held with the key |
 * | KF_ALT | 4 | Alt was held with the key |
 * | KF_KEYPAD | 8 | the key is on the numeric keypad |
 *
 * The constants are in inkey.ch.
 *
 * $DESCRIPTION$
 * With `INKEY_EXT` in the event mask Inkey() returns extended key codes.
 * The screen driver stores in such a code the Shift, Ctrl and Alt keys
 * that were held when the key was pressed, and whether the key is on the
 * keypad. GtKeyMod() takes these flags out of the code. Test one flag
 * with BitAnd(), for example `BitAnd( GtKeyMod( nKey ), KF_SHIFT ) != 0`.
 *
 * The flags belong to the key event. They do not change when the user
 * releases Shift later. GtIsShift(), GtIsCtrl() and GtIsAlt() tell the
 * state of the keyboard at the time of their call instead.
 *
 * GtKeyMod() returns 0 for:
 *
 * - a classic key code, as Inkey() returns it without `INKEY_EXT`, for
 *   example K_ALT_A or K_CTRL_F1. Such a code has no flags, the modifier
 *   is part of the key itself.
 * - an extended code of a mouse position. Its bits hold the row and the
 *   column, not flags.
 *
 * A character above U+FFFF keeps only KF_SHIFT, KF_CTRL and KF_ALT in its
 * extended code, so GtKeyMod() returns at most 7 for it. A key code of a
 * mouse button carries flags like a key of the keyboard.
 *
 * $NOTES$
 * GtKeyMod() only reads the number. It does not need a screen driver and
 * gives the same result with every driver.
 *
 * `nKey` that is missing or not a number raises argument error 1102.
 *
 * The example cannot wait for keys, so s_KeyCode() and s_MousePos()
 * build extended codes in the form that Inkey() returns. The example
 * also calls the function with invalid arguments on purpose. These calls
 * must raise argument error 1102. s_ErrorCode() catches the error so
 * that the example continues.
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
 * GtIsShift(), GtIsCtrl(), GtIsAlt(), KbdStat()
 *
 * $DOCEND$
 */

#include "inkey.ch"

// Types of extended key codes
#define EXT_KEY          1
#define EXT_CHAR         2
#define EXT_MOUSEKEY     4

PROCEDURE Main()

   s_Check( 'Ctrl+F1                              ', GtKeyMod( s_KeyCode( EXT_KEY, KF_CTRL, KX_F1 ) ), KF_CTRL )
   s_Check( 'Shift+Alt+Up                         ', GtKeyMod( s_KeyCode( EXT_KEY, KF_SHIFT + KF_ALT, KX_UP ) ), KF_SHIFT + KF_ALT )
   s_Check( 'Keypad 5                             ', GtKeyMod( s_KeyCode( EXT_KEY, KF_KEYPAD, KX_CENTER ) ), KF_KEYPAD )
   s_Check( 'Enter without modifiers              ', GtKeyMod( s_KeyCode( EXT_KEY, 0, KX_ENTER ) ), 0 )
   s_Check( 'Alt+a as a character                 ', GtKeyMod( s_KeyCode( EXT_CHAR, KF_ALT, Asc( "a" ) ) ), KF_ALT )
   s_Check( 'Shift+left mouse button              ', GtKeyMod( s_KeyCode( EXT_MOUSEKEY, KF_SHIFT, K_LBUTTONDOWN ) ), KF_SHIFT )
   s_Check( 'Ctrl+U+1F600                         ', GtKeyMod( s_BigChar( KF_CTRL, 128512 ) ), KF_CTRL )
   s_Check( 'Mouse position gives 0               ', GtKeyMod( s_MousePos( 1, 100 ) ), 0 )
   s_Check( 'Test one flag with BitAnd()          ', BitAnd( GtKeyMod( s_KeyCode( EXT_KEY, KF_SHIFT + KF_CTRL, KX_F1 ) ), KF_SHIFT ) != 0, .T. )

   s_Check( 'Classic K_ALT_A gives 0              ', GtKeyMod( K_ALT_A ), 0 )
   s_Check( 'Classic K_CTRL_F1 gives 0            ', GtKeyMod( K_CTRL_F1 ), 0 )
   s_Check( 'Classic K_LBUTTONDOWN gives 0        ', GtKeyMod( K_LBUTTONDOWN ), 0 )
   s_Check( 'No key gives 0                       ', GtKeyMod( 0 ), 0 )

   s_Check( 'Argument error 1102: missing nKey    ', s_ErrorCode( {|| GtKeyMod() } ), 1102 )
   s_Check( 'Argument error 1102: NIL             ', s_ErrorCode( {|| GtKeyMod( NIL ) } ), 1102 )
   s_Check( 'Argument error 1102: string          ', s_ErrorCode( {|| GtKeyMod( "A" ) } ), 1102 )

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
