/*
 * $DOC$
 * $NAME$
 * LastKey()
 *
 * $ONELINER$
 * Return the last key that Inkey() took from the keyboard buffer
 *
 * $SYNTAX$
 * LastKey() --> nInkeyCode
 *
 * $ARGUMENTS$
 * None. Arguments are ignored.
 *
 * $RETURNS$
 * The code of the last key that Inkey() returned, or the value set with
 * SetLastKey().
 *
 * $DESCRIPTION$
 * LastKey() returns the key that Inkey() took last. The functions of the
 * runtime that read keys with Inkey(), for example Alert() and READ, set
 * it too.
 *
 * LastKey() changes when:
 *
 * - Inkey() takes a key from the buffer. The key is stored as Inkey()
 *   returns it, after the event mask.
 * - the block of GtSetKeyFilter() changes the key. LastKey() returns the
 *   result of the block. When the block drops the key with 0, LastKey()
 *   returns 0.
 * - the block of GtSetKeyRead() gives a key that the event mask lets
 *   through.
 * - SetLastKey() sets a new value.
 *
 * LastKey() does not change when:
 *
 * - Inkey() returns 0 because no key came in time.
 * - the event mask of Inkey() stops a key and removes it from the buffer.
 * - NextKey() looks at a key, KEYBOARD puts a text or KeyPut() puts a key.
 *
 * LastKey() returns the stored key as Inkey() returns it with the mask
 * `INKEY_ALLEVENTS`. Keys, mouse events and events of the window such as
 * K_RESIZE come back unchanged. An extended key code is converted to its
 * classic code the way GtKeyStd() does it. After `Inkey( NIL,
 * INKEY_KEYBOARD + INKEY_EXT )` has returned the extended code of Ctrl+F1,
 * LastKey() returns K_CTRL_F1. A character above 127 keeps its extended
 * code, GtKeyChar() gives its text.
 *
 * LastKey() does not run the blocks of SetKey().
 *
 * $NOTES$
 * LastKey() works without a screen driver and never raises an error.
 * Without a screen driver it returns the value of the last SetLastKey(),
 * 0 at the start of the program. With a screen driver LastKey() also
 * takes one waiting event from the driver into the keyboard buffer, as
 * NextKey() does. With SET CANCEL ON, Alt+C from the screen driver then
 * ends the program.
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
 * Inkey(), NextKey(), SetLastKey(), GtKeyStd(), GtKeyChar(), GtSetKeyFilter(), GtSetKeyRead()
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
   LOCAL nKey

   // Inkey() sets LastKey()
   Keyboard( "ab" )
   Inkey()
   s_Check( 'After Inkey(): "a"                   ', LastKey(), Asc( "a" ) )
   s_Check( 'NextKey() shows "b"                  ', NextKey(), Asc( "b" ) )
   s_Check( 'LastKey() stays "a"                  ', LastKey(), Asc( "a" ) )
   Inkey()
   s_Check( 'After Inkey(): "b"                   ', LastKey(), Asc( "b" ) )
   Inkey( NIL, INKEY_KEYBOARD )
   s_Check( 'No key: LastKey() stays "b"          ', LastKey(), Asc( "b" ) )
   Keyboard( "c" )
   s_Check( 'Keyboard() does not change it        ', LastKey(), Asc( "b" ) )
   Inkey()

   // Mouse events and events of the window
   Keyboard( "" )
   KeyPut( K_LBUTTONDOWN )
   Inkey()
   s_Check( 'After a click: K_LBUTTONDOWN         ', LastKey(), K_LBUTTONDOWN )
   KeyPut( K_RESIZE )
   Inkey( NIL, INKEY_ALLEVENTS )
   s_Check( 'After K_RESIZE: K_RESIZE             ', LastKey(), K_RESIZE )
   KeyPut( K_LBUTTONDOWN )
   Inkey( NIL, INKEY_KEYBOARD )
   s_Check( 'A stopped key does not change it     ', LastKey(), K_RESIZE )

   // An extended code comes back as its classic code
   KeyPut( nCode )
   s_Check( 'INKEY_EXT: Inkey() gives the code    ', Inkey( NIL, INKEY_KEYBOARD + INKEY_EXT ), nCode )
   s_Check( 'LastKey() gives K_CTRL_F1            ', LastKey(), K_CTRL_F1 )
   Keyboard( "ą" )
   nKey := Inkey()
   s_Check( '"ą" keeps its extended code          ', LastKey(), nKey )
   s_Check( 'GtKeyChar( LastKey() ) is "ą"        ', GtKeyChar( LastKey() ), "ą" )

   // The filter block sets LastKey()
   GtSetKeyFilter( {| nIn | IIF( nIn == Asc( "x" ), 0, IIF( nIn == Asc( "y" ), Asc( "Y" ), nIn ) ) } )
   Keyboard( "yx" )
   Inkey()
   s_Check( 'The result of the filter: "Y"        ', LastKey(), Asc( "Y" ) )
   Inkey()
   s_Check( 'A dropped key gives 0                ', LastKey(), 0 )
   GtSetKeyFilter()

   // The read block sets LastKey()
   GtSetKeyRead( {|| Asc( "r" ) } )
   Inkey()
   GtSetKeyRead()
   s_Check( 'The key of the read block: "r"       ', LastKey(), Asc( "r" ) )

   // SetLastKey()
   SetLastKey( K_ESC )
   s_Check( 'After SetLastKey( K_ESC )            ', LastKey(), K_ESC )
   SetLastKey( nCode )
   s_Check( 'SetLastKey( nCode ) gives K_CTRL_F1  ', LastKey(), K_CTRL_F1 )

   s_Check( 'An argument raises no error          ', s_ErrorCode( {|| LastKey( "x" ) } ), 0 )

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
