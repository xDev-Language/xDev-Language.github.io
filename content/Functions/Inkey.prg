/*
 * $DOC$
 * $NAME$
 * Inkey()
 *
 * $ONELINER$
 * Take the next key or mouse event from the keyboard buffer
 *
 * $SYNTAX$
 * Inkey( [nSeconds], [nEventMask] ) --> nInkeyCode
 *
 * $ARGUMENTS$
 * `nSeconds`: how long Inkey() waits for a key, in seconds. Fractions
 * are allowed, for example 0.5. Without `nSeconds` Inkey() does not wait.
 *
 * - 0 waits until a key comes, with no time limit.
 * - a negative number does not wait, the same as no `nSeconds`.
 * - any other number waits at most this time, also a very short one such
 *   as 0.005.
 * - NIL as the only argument, `Inkey( NIL )`, also waits until a key
 *   comes.
 * - NIL followed by `nEventMask`, `Inkey( NIL, nEventMask )`, does not
 *   wait.
 *
 * `nEventMask`: the kinds of events that Inkey() returns, a sum of the
 * INKEY_ constants of inkey.ch. Without `nEventMask` the mask is
 * `INKEY_ALL`. A number with decimals is cut to a whole number.
 *
 * - `INKEY_MOVE` (1): a move of the mouse, K_MOUSEMOVE and K_NCMOUSEMOVE.
 * - `INKEY_LDOWN` (2): K_LBUTTONDOWN and K_LDBLCLK.
 * - `INKEY_LUP` (4): K_LBUTTONUP.
 * - `INKEY_RDOWN` (8): K_RBUTTONDOWN and K_RDBLCLK.
 * - `INKEY_RUP` (16): K_RBUTTONUP.
 * - `INKEY_MMIDDLE` (32): K_MBUTTONDOWN, K_MBUTTONUP and K_MDBLCLK.
 * - `INKEY_MWHEEL` (64): K_MWFORWARD, K_MWBACKWARD, K_MWLEFT and
 *   K_MWRIGHT.
 * - `INKEY_KEYBOARD` (128): every other code, the keys of the keyboard.
 * - `INKEY_ALL` (255): the keyboard and the mouse, all of the above.
 * - `INKEY_GTEVENT` (1024): the events of the window and the terminal,
 *   K_RESIZE, K_CLOSE, K_GOTFOCUS, K_LOSTFOCUS, K_CONNECT, K_DISCONNECT,
 *   K_TERMINATE and K_MENU.
 * - `INKEY_EXT` (2048): return extended key codes.
 * - `INKEY_ALLEVENTS` (1279): `INKEY_ALL` plus `INKEY_GTEVENT`.
 *
 * $RETURNS$
 * The code of the key or of the event, 0 when no key came in time.
 *
 * $DESCRIPTION$
 * Inkey() takes the next key from the keyboard buffer and removes it.
 * The keys come in this order: first the text of KEYBOARD, then the keys
 * of KeyPut() and the keys and mouse events of the screen driver, in the
 * order they arrived. Before each look into the buffer Inkey() takes one
 * waiting event from the screen driver into the buffer.
 *
 * The event mask chooses the keys:
 *
 * - a key that the mask lets through is removed from the buffer and
 *   returned.
 * - a key that the mask stops is removed from the buffer too and is lost.
 *   Inkey() goes on with the next key in the buffer, also when it has no
 *   time to wait.
 *
 * While it waits Inkey() looks for keys about every 5 milliseconds. When
 * the time ends without a key, Inkey() returns 0.
 *
 * The default mask `INKEY_ALL` has no `INKEY_GTEVENT`. A K_RESIZE or a
 * K_CLOSE in the buffer is lost when the program calls Inkey() without a
 * mask. A program that wants these events adds `INKEY_GTEVENT` to the
 * mask. Set( _SET_EVENTMASK ) is not used, the default is always
 * `INKEY_ALL`.
 *
 * Without `INKEY_EXT` in the mask Inkey() returns the classic codes of
 * inkey.ch, for example K_CTRL_F1. The screen driver gives the keys as
 * extended codes and Inkey() converts them the way GtKeyStd() does. With
 * `INKEY_EXT` Inkey() returns the extended code of a key of the driver.
 * GtKeyVal(), GtKeyMod() and GtKeyChar() read its parts. A classic code
 * put with KeyPut() stays a classic code also with `INKEY_EXT`.
 *
 * A character above 127, from the driver or from the text of KEYBOARD or
 * KeyPut(), has no classic code. Inkey() returns its extended code also
 * without `INKEY_EXT`. GtKeyChar() gives its text.
 *
 * A key whose classic code is 0, for example Pause, is lost without
 * `INKEY_EXT`, the same as a key that the mask stops.
 *
 * Mouse events come only from a screen driver with a mouse. MRow() and
 * MCol() give the position of the mouse.
 *
 * Inkey() does not run the blocks of SetKey(). A key with a SetKey()
 * block comes back to the program like any other key. READ and MENU TO,
 * among others, look for SetKey() blocks themselves.
 *
 * The key that Inkey() returns becomes the value of LastKey(). When no
 * key comes, LastKey() does not change.
 *
 * When a block of GtSetKeyRead() is set, Inkey() calls it first. A key
 * from this block that the mask lets through is returned at once. When a
 * block of GtSetKeyFilter() is set, Inkey() gives each key from the
 * buffer to this block and returns its result. A result of 0 drops the
 * key.
 *
 * $NOTES$
 * Inkey() needs a screen driver. Without one it raises error 1901. This
 * check comes before the check of the arguments.
 *
 * `nSeconds` that is not a number and not NIL raises argument error 1102.
 * `nEventMask` that is given and is not a number raises argument error
 * 1102, also NIL: `Inkey( 1, NIL )` is an error.
 *
 * With SET CANCEL ON, Alt+C from the screen driver ends the program while
 * Inkey() reads the driver.
 *
 * The buffer holds 50 keys. KEYBOARD replaces all waiting keys with its
 * text, KeyPut() adds keys at the end. The KEYBOARD command and the
 * SetKey() function have their own entries.
 *
 * The example cannot wait for keys the user presses. It puts the keys
 * with Keyboard() and KeyPut() first, and the only wait is a short one in
 * an empty buffer. `Inkey( NIL )` and `Inkey( 0 )` are called only when a
 * key is already waiting, otherwise they would wait for ever.
 * s_KeyCode() builds an extended key code in the form that Inkey()
 * returns. The calls with invalid arguments must raise argument error
 * 1102. s_ErrorCode() catches the error so that the example continues.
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
 * NextKey(), LastKey(), Keyboard(), SetKey(), KeyPut(), GtKeyStd(), GtKeyChar(), GtSetKeyFilter(), GtSetKeyRead(), MRow(), MCol()
 *
 * $DOCEND$
 */

#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

// Type of an extended key code of a key that is not a character
#define EXT_KEY          1

PROCEDURE Main()

   LOCAL nCode := s_KeyCode( EXT_KEY, KF_CTRL, KX_F1 )
   LOCAL nStart, nKey
   LOCAL lRan := .F.

   // Without a time Inkey() does not wait
   Keyboard( "abc" )
   s_Check( 'Inkey() takes "a"                    ', Inkey(), Asc( "a" ) )
   s_Check( 'Inkey( NIL ) takes "b"               ', Inkey( NIL ), Asc( "b" ) )
   s_Check( 'Inkey( 0 ) takes "c"                 ', Inkey( 0 ), Asc( "c" ) )
   s_Check( 'Empty buffer: Inkey() gives 0        ', Inkey(), 0 )
   s_Check( 'Inkey( NIL, nMask ) does not wait    ', Inkey( NIL, INKEY_KEYBOARD ), 0 )

   // A short wait in an empty buffer
   nStart := Seconds()
   s_Check( 'Empty buffer: Inkey( 0.2 ) gives 0   ', Inkey( 0.2, INKEY_KEYBOARD ), 0 )
   s_Check( 'and it waited                        ', Seconds() - nStart >= 0.15, .T. )
   nStart := Seconds()
   s_Check( 'Inkey( 0.005 ) gives 0               ', Inkey( 0.005, INKEY_KEYBOARD ), 0 )
   s_Check( 'Inkey( -1 ) gives 0                  ', Inkey( -1, INKEY_KEYBOARD ), 0 )
   s_Check( 'and both returned at once            ', Seconds() - nStart < 0.5, .T. )
   Keyboard( "d" )
   s_Check( 'Inkey( 1 ) returns a waiting key     ', Inkey( 1 ), Asc( "d" ) )
   Keyboard( "x" )
   s_Check( 'Inkey( -1 ) returns a waiting key    ', Inkey( -1 ), Asc( "x" ) )

   // The mask removes the keys it stops
   Keyboard( "" )
   KeyPut( K_LBUTTONDOWN )
   KeyPut( "e" )
   s_Check( 'Inkey() skips the click to "e"       ', Inkey( NIL, INKEY_KEYBOARD ), Asc( "e" ) )
   s_Check( 'and the click is gone                ', Inkey(), 0 )
   KeyPut( K_LBUTTONDOWN )
   KeyPut( "f" )
   s_Check( 'With a time Inkey() skips to "f"     ', Inkey( 1, INKEY_KEYBOARD ), Asc( "f" ) )
   KeyPut( "g" )
   KeyPut( K_LBUTTONDOWN )
   s_Check( 'A mouse mask takes the click         ', Inkey( NIL, INKEY_LDOWN ), K_LBUTTONDOWN )
   s_Check( 'and drops "g"                        ', Inkey(), 0 )

   // INKEY_ALL has the mouse
   KeyPut( K_LBUTTONDOWN )
   s_Check( 'Default mask: K_LBUTTONDOWN          ', Inkey(), K_LBUTTONDOWN )
   KeyPut( K_MWFORWARD )
   s_Check( 'Default mask: K_MWFORWARD            ', Inkey(), K_MWFORWARD )

   // INKEY_ALL has no events of the window
   Keyboard( "" )
   KeyPut( K_RESIZE )
   s_Check( 'Default mask drops K_RESIZE          ', Inkey(), 0 )
   s_Check( 'and K_RESIZE is gone                 ', Inkey( NIL, INKEY_ALLEVENTS ), 0 )
   KeyPut( K_RESIZE )
   s_Check( 'INKEY_GTEVENT gives K_RESIZE         ', Inkey( NIL, INKEY_ALL + INKEY_GTEVENT ), K_RESIZE )
   KeyPut( K_CLOSE )
   s_Check( 'INKEY_ALLEVENTS gives K_CLOSE        ', Inkey( NIL, INKEY_ALLEVENTS ), K_CLOSE )

   // Extended key codes
   Keyboard( "" )
   KeyPut( nCode )
   s_Check( 'Without INKEY_EXT: K_CTRL_F1         ', Inkey(), K_CTRL_F1 )
   KeyPut( nCode )
   s_Check( 'With INKEY_EXT: the extended code    ', Inkey( NIL, INKEY_KEYBOARD + INKEY_EXT ), nCode )
   KeyPut( K_CTRL_F1 )
   s_Check( 'A classic code stays classic         ', Inkey( NIL, INKEY_KEYBOARD + INKEY_EXT ), K_CTRL_F1 )
   KeyPut( s_KeyCode( EXT_KEY, 0, KX_PAUSE ) )
   KeyPut( "h" )
   s_Check( 'Without INKEY_EXT Pause is skipped   ', Inkey(), Asc( "h" ) )
   s_Check( 'and lost                             ', Inkey( NIL, INKEY_KEYBOARD + INKEY_EXT ), 0 )
   Keyboard( "ą" )
   nKey := Inkey()
   s_Check( '"ą" comes as an extended code        ', nKey > 255, .T. )
   s_Check( 'GtKeyChar() gives its text           ', GtKeyChar( nKey ), "ą" )

   // Inkey() does not run SetKey() blocks
   SetKey( K_F2, {|| lRan := .T. } )
   KeyPut( K_F2 )
   s_Check( 'Inkey() returns K_F2                 ', Inkey(), K_F2 )
   s_Check( 'and the SetKey() block did not run   ', lRan, .F. )
   SetKey( K_F2, NIL )

   // The key becomes LastKey()
   Keyboard( "i" )
   Inkey()
   s_Check( 'LastKey() is "i"                     ', LastKey(), Asc( "i" ) )
   Inkey( NIL, INKEY_KEYBOARD )
   s_Check( 'No key: LastKey() stays "i"          ', LastKey(), Asc( "i" ) )

   s_Check( 'Argument error 1102: string seconds  ', s_ErrorCode( {|| Inkey( "1" ) } ), 1102 )
   s_Check( 'Argument error 1102: logical seconds ', s_ErrorCode( {|| Inkey( .T. ) } ), 1102 )
   s_Check( 'Argument error 1102: string mask     ', s_ErrorCode( {|| Inkey( 1, "x" ) } ), 1102 )
   s_Check( 'Argument error 1102: NIL mask        ', s_ErrorCode( {|| Inkey( NIL, NIL ) } ), 1102 )

RETURN

// An extended key code: the mark 1073741824, the type in the high byte, 8 bits of flags, then a 16 bit value
STATIC FUNCTION s_KeyCode( nType, nFlags, nValue )

RETURN 1073741824 + nType * 16777216 + nFlags * 65536 + nValue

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
