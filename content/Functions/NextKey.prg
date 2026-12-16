/*
 * $DOC$
 * $NAME$
 * NextKey()
 *
 * $ONELINER$
 * Read the next key in the keyboard buffer without taking it
 *
 * $SYNTAX$
 * NextKey() --> nInkeyCode
 *
 * $ARGUMENTS$
 * None. Arguments are ignored.
 *
 * $RETURNS$
 * The code of the next key that Inkey() would take, 0 when no such key
 * waits.
 *
 * $DESCRIPTION$
 * NextKey() looks at the first key in the keyboard buffer and leaves it
 * there. The next Inkey() takes the same key. Calling NextKey() again
 * gives the same key again. NextKey() removes nothing from the buffer.
 *
 * NextKey() sees the keys in the order of Inkey(): first the text of
 * KEYBOARD, then the keys of KeyPut() and of the screen driver. Before it
 * looks, NextKey() takes one waiting event from the screen driver into
 * the buffer, so a key the user has just pressed is seen.
 *
 * NextKey() uses the event mask `INKEY_ALL`, the default mask of Inkey():
 *
 * - keys and mouse events are returned.
 * - an extended key code of the screen driver is returned as its classic
 *   code, for example K_CTRL_F1, the way GtKeyStd() converts it. A
 *   character above 127 keeps its extended code. NextKey() never returns
 *   the extended code of a key that has a classic code, even when the
 *   program reads keys with `INKEY_EXT`.
 * - an event of the window, for example K_RESIZE or K_CLOSE, is stopped
 *   by this mask. NextKey() looks past it and returns the first key behind
 *   it. The event stays in the buffer and Inkey() with `INKEY_GTEVENT` in
 *   its mask still returns it. The same holds for a key whose classic code
 *   is 0, for example Pause.
 *
 * NextKey() shows the key as it is in the buffer. The block of
 * GtSetKeyFilter() is not called, so Inkey() may return another key. The
 * block of GtSetKeyRead() is not called either.
 *
 * NextKey() does not change LastKey() and does not run the blocks of
 * SetKey().
 *
 * $NOTES$
 * NextKey() needs a screen driver. Without one it raises error 1901.
 *
 * With SET CANCEL ON, Alt+C from the screen driver ends the program while
 * NextKey() reads the driver.
 *
 * The example puts the keys with Keyboard() and KeyPut() and never waits
 * for keys the user presses. s_KeyCode() builds an extended key code in
 * the form that Inkey() returns. s_ErrorCode() shows that an argument
 * raises no error.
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
 * Inkey(), LastKey(), Keyboard(), KeyPut(), GtKeyStd(), GtSetKeyFilter()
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

   // NextKey() leaves the key in the buffer
   Keyboard( "ab" )
   s_Check( 'NextKey() shows "a"                  ', NextKey(), Asc( "a" ) )
   s_Check( 'NextKey() again shows "a"            ', NextKey(), Asc( "a" ) )
   s_Check( 'Inkey() takes "a"                    ', Inkey(), Asc( "a" ) )
   s_Check( 'NextKey() shows "b"                  ', NextKey(), Asc( "b" ) )
   s_Check( 'LastKey() stays "a"                  ', LastKey(), Asc( "a" ) )
   s_Check( 'Inkey() takes "b"                    ', Inkey(), Asc( "b" ) )
   s_Check( 'Empty buffer: NextKey() gives 0      ', NextKey(), 0 )

   // Mouse events are shown
   KeyPut( K_LBUTTONDOWN )
   s_Check( 'NextKey() shows K_LBUTTONDOWN        ', NextKey(), K_LBUTTONDOWN )
   Inkey()

   // An extended code is shown as its classic code
   Keyboard( "" )
   KeyPut( nCode )
   s_Check( 'NextKey() shows K_CTRL_F1            ', NextKey(), K_CTRL_F1 )
   s_Check( 'INKEY_EXT: Inkey() gives the code    ', Inkey( NIL, INKEY_KEYBOARD + INKEY_EXT ), nCode )

   // An event of the window stays in the buffer
   Keyboard( "" )
   KeyPut( K_RESIZE )
   s_Check( 'Only K_RESIZE: NextKey() gives 0     ', NextKey(), 0 )
   KeyPut( "c" )
   s_Check( 'NextKey() looks past it to "c"       ', NextKey(), Asc( "c" ) )
   s_Check( 'K_RESIZE still waits for Inkey()     ', Inkey( NIL, INKEY_ALLEVENTS ), K_RESIZE )
   s_Check( 'Inkey() takes "c"                    ', Inkey(), Asc( "c" ) )

   // Inkey() without INKEY_GTEVENT takes the key that NextKey() shows
   KeyPut( K_RESIZE )
   KeyPut( "e" )
   s_Check( 'NextKey() shows "e"                  ', NextKey(), Asc( "e" ) )
   s_Check( 'Inkey() takes "e"                    ', Inkey(), Asc( "e" ) )

   // NextKey() is before the filter
   GtSetKeyFilter( {| nKey | IIF( nKey == Asc( "d" ), Asc( "D" ), nKey ) } )
   Keyboard( "d" )
   s_Check( 'NextKey() shows "d"                  ', NextKey(), Asc( "d" ) )
   s_Check( 'Inkey() gives "D" from the filter    ', Inkey(), Asc( "D" ) )
   GtSetKeyFilter()

   s_Check( 'An argument raises no error          ', s_ErrorCode( {|| NextKey( "x" ) } ), 0 )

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
