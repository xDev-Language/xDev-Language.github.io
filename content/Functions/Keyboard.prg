/*
 * $DOC$
 * $NAME$
 * Keyboard()
 *
 * $ONELINER$
 * Replace the waiting keys with the characters of a text
 *
 * $SYNTAX$
 * KEYBOARD <cText>
 * CLEAR TYPEAHEAD
 * Keyboard( [cText] ) --> NIL
 *
 * $ARGUMENTS$
 * `cText` A text in UTF-8. Each character becomes one key. Without
 * `cText`, or with a value that is not a string, the waiting keys are
 * only removed.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * Keyboard() first empties the keyboard buffer. The keys that wait in it
 * and the rest of the text of an earlier KEYBOARD are removed. Then the
 * characters of `cText` wait as keys. Inkey(), NextKey() and every
 * function that reads keys get them one by one, in the order of the text.
 *
 * - A character from 1 to 127 comes as its code, for example "a" as 97.
 *   Chr( 13 ) comes as K_ENTER.
 * - The semicolon, Chr( 59 ), also comes as K_ENTER, as in xBase. A real
 *   semicolon key can be put with KeyPut( 59 ).
 * - Chr( 10 ) stays 10. It is not changed to K_ENTER.
 * - A character beyond ASCII comes as one extended key code, the same
 *   code that Inkey() returns for such a letter typed by the user.
 *   GtKeyChar() gives its text back.
 * - A byte that is not valid UTF-8 comes as the character U+FFFD, and the
 *   rest of the text still comes.
 *
 * The text is kept apart from the keyboard buffer and has no length limit.
 * Inkey() takes the text first. Keys of KeyPut() and keys the user types
 * while the text waits come after the whole text. The keyboard buffer
 * itself, which KeyPut() and the typed keys fill, holds 50 keys.
 * Set( _SET_TYPEAHEAD ) changes neither of them: the runtime keeps the
 * value of the setting but does not use it.
 *
 * Keyboard() puts only text. A number, an array or any other value is not
 * an error: the buffer is emptied and no key is put. KeyPut() takes key
 * codes, texts and arrays and keeps the waiting keys.
 *
 * The keys of the text go through the event mask and through the block of
 * GtSetKeyFilter() like typed keys. LastKey() returns the last of them
 * that Inkey() read.
 *
 * The commands are rules of std.ch:
 *
 * - `KEYBOARD <cText>` calls `__Keyboard( <cText> )`, and __Keyboard()
 *   calls Keyboard( cText ).
 * - `KEYBOARD ( )` and `CLEAR TYPEAHEAD` call `__Keyboard()`, which only
 *   empties the buffer.
 *
 * A statement that starts with Keyboard( ... ) is taken for the command
 * KEYBOARD, so it goes through __Keyboard() too. Inside an expression
 * Keyboard() is called directly. The keys are the same in both cases.
 *
 * $NOTES$
 * Keyboard() needs a screen driver. Without one it raises error 1901.
 * It does not check the type of its argument and raises no argument
 * error.
 *
 * The example puts keys with KEYBOARD, Keyboard() and KeyPut() and reads
 * them with Inkey() without waiting. It never waits for a key of the user
 * and empties the buffer at the end. s_ErrorCode() catches an error, here
 * to show that a wrong argument raises none.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * std.ch
 *
 * $SEEALSO$
 * KeyPut(), Inkey(), NextKey(), GtKeyChar(), GtSetKeyFilter(), SetKey()
 *
 * $DOCEND$
 */

#include "std.ch"
#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nCount := 0

   // KEYBOARD removes the waiting keys first
   KeyPut( K_F2 )
   KEYBOARD "ab"
   s_Check( 'KEYBOARD "ab" gives "a" first           ', Inkey(), Asc( "a" ) )
   s_Check( 'then "b"                                ', Inkey(), Asc( "b" ) )
   s_Check( 'K_F2 put before KEYBOARD is gone        ', Inkey(), 0 )

   // The function in an expression does the same and returns NIL
   s_Check( 'Keyboard( "xy" ) returns NIL            ', Keyboard( "xy" ), NIL )
   s_Check( 'NextKey() shows "x"                     ', NextKey(), Asc( "x" ) )
   s_Check( 'Inkey() reads "x" and "y"               ', Chr( Inkey() ) + Chr( Inkey() ), "xy" )
   s_Check( 'LastKey() is "y"                        ', LastKey(), Asc( "y" ) )

   // Keys of KeyPut() come after the text
   KEYBOARD "c"
   KeyPut( K_F2 )
   s_Check( 'The text comes first: "c"               ', Inkey(), Asc( "c" ) )
   s_Check( 'then the key of KeyPut()                ', Inkey(), K_F2 )

   // Chr( 13 ) and the semicolon are Enter, Chr( 10 ) stays 10
   KEYBOARD "1" + Chr( 59 ) + "2" + Chr( 13 ) + Chr( 10 )
   s_Check( 'First "1"                               ', Inkey(), Asc( "1" ) )
   s_Check( 'The semicolon comes as K_ENTER          ', Inkey(), K_ENTER )
   s_Check( 'Then "2"                                ', Inkey(), Asc( "2" ) )
   s_Check( 'Chr( 13 ) comes as K_ENTER              ', Inkey(), K_ENTER )
   s_Check( 'Chr( 10 ) comes as 10                   ', Inkey(), 10 )

   // A character beyond ASCII is one key
   KEYBOARD "ąé€"
   s_Check( '"ą" is one key                          ', GtKeyChar( Inkey() ), "ą" )
   s_Check( '"é" is one key                          ', GtKeyChar( Inkey() ), "é" )
   s_Check( '"€" is one key                          ', GtKeyChar( Inkey() ), "€" )
   s_Check( 'Three characters give three keys        ', NextKey(), 0 )

   // The text has no limit of 50 keys
   KEYBOARD Replicate( "z", 200 )
   DO WHILE Inkey() == Asc( "z" )
      nCount++
   ENDDO
   s_Check( 'All 200 characters come                 ', nCount, 200 )

   // A value that is not a string only empties the buffer
   KeyPut( K_F2 )
   Keyboard( 65 )
   s_Check( 'A number puts no key                    ', NextKey(), 0 )
   KeyPut( K_F2 )
   Keyboard( { 65, 66 } )
   s_Check( 'An array puts no key                    ', NextKey(), 0 )
   s_Check( 'A date raises no error                  ', s_ErrorCode( {|| Keyboard( Date() ) } ), 0 )

   // Ways to empty the buffer
   KeyPut( K_F2 )
   KEYBOARD ""
   s_Check( 'KEYBOARD "" empties the buffer          ', NextKey(), 0 )
   KEYBOARD "abc"
   CLEAR TYPEAHEAD
   s_Check( 'CLEAR TYPEAHEAD removes the text        ', NextKey(), 0 )
   KeyPut( K_F2 )
   Keyboard()
   s_Check( 'Keyboard() without argument empties it  ', NextKey(), 0 )

   // No key stays after the example
   CLEAR TYPEAHEAD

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
