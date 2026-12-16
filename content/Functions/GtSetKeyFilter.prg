/*
 * $DOC$
 * $NAME$
 * GtSetKeyFilter()
 *
 * $ONELINER$
 * Set a block that sees and can change every key Inkey() takes
 *
 * $SYNTAX$
 * GtSetKeyFilter( [bFilter] ) --> NIL
 *
 * $ARGUMENTS$
 * `bFilter`: a code block that gets one argument, the key, and returns
 * the key that Inkey() gives to the program. Without `bFilter`, or with
 * NIL, the filter is removed.
 *
 * $RETURNS$
 * NIL. The previous block is not returned.
 *
 * $DESCRIPTION$
 * GtSetKeyFilter() installs a filter for the keys. Each time Inkey() takes
 * a key from the keyboard buffer or from the text of KEYBOARD, it calls
 * the block with this key and uses the result instead:
 *
 * - The block gets the key as Inkey() would return it. The event mask has
 *   already chosen and converted it, so the block gets a classic code
 *   such as K_CTRL_F1 when the mask has no `INKEY_EXT`, and the extended
 *   code when it has `INKEY_EXT`. Keys the mask stops do not reach the
 *   block.
 * - A number other than 0 is the key that Inkey() returns. It may be any
 *   number. The event mask does not check it again. A number with
 *   decimals is cut to a whole number.
 * - 0 drops the key. A result that is not a number drops the key too.
 *   Inkey() without a time to wait then returns 0. Inkey() with a time
 *   goes on with the next key and waits for it.
 *
 * LastKey() returns the result of the block, also 0 after a dropped key.
 * NextKey() shows the next key as it is in the buffer, before the filter.
 *
 * The filter works for every key that Inkey() reads, so also for Alert()
 * and for the functions of the runtime that read keys with Inkey(). A
 * key that the block of GtSetKeyRead() returns does not go through the
 * filter. While the block runs, an Inkey() inside it reads keys without
 * calling the block again.
 *
 * A new block replaces the old one. There is one filter for the screen.
 *
 * $NOTES$
 * GtSetKeyFilter() does not return the previous block and there is no
 * function that reads it. A program or a library that sets a filter for
 * a while cannot give the old one back. It must know which block was set
 * before, or remove the filter with `GtSetKeyFilter()`.
 *
 * The filter is the same in every screen driver. The keys themselves
 * come from the driver.
 *
 * `bFilter` that is not a code block and not NIL raises argument error
 * 1102. This check comes first and works also without a screen driver.
 * With a valid argument GtSetKeyFilter() needs a screen driver. Without
 * one it raises error 1901.
 *
 * The example uses Keyboard() and KeyPut() instead of keys the user
 * presses, and removes the filter at the end. The calls with invalid
 * arguments must raise argument error 1102. s_ErrorCode() catches the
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
 * GtSetKeyRead(), GtKeyStd(), GtKeyChar(), KeyPut()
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

   LOCAL nSeen := -1
   LOCAL nCode := s_KeyCode( EXT_KEY, KF_CTRL, KX_F1 )
   LOCAL bUpper := {| nKey | IIF( nKey >= Asc( "a" ) .AND. nKey <= Asc( "z" ), nKey - 32, nKey ) }

   // The filter changes the key
   s_Check( 'GtSetKeyFilter( bUpper ) is NIL      ', GtSetKeyFilter( bUpper ), NIL )
   Keyboard( "ab1" )
   s_Check( 'NextKey() is before the filter       ', NextKey(), Asc( "a" ) )
   s_Check( '"a" becomes "A"                      ', Inkey(), Asc( "A" ) )
   s_Check( '"b" becomes "B"                      ', Inkey(), Asc( "B" ) )
   s_Check( 'LastKey() is the result of the block ', LastKey(), Asc( "B" ) )
   s_Check( '"1" stays "1"                        ', Inkey(), Asc( "1" ) )
   s_Check( 'Empty buffer gives 0                 ', Inkey( NIL, INKEY_KEYBOARD ), 0 )

   // 0 drops the key
   GtSetKeyFilter( {| nKey | IIF( nKey == Asc( "x" ), 0, nKey ) } )
   Keyboard( "axb" )
   s_Check( 'First "a"                            ', Inkey(), Asc( "a" ) )
   s_Check( 'Dropped "x": Inkey() gives 0         ', Inkey(), 0 )
   s_Check( 'LastKey() is 0 after the drop        ', LastKey(), 0 )
   s_Check( 'Then "b"                             ', Inkey(), Asc( "b" ) )
   Keyboard( "xc" )
   s_Check( 'Inkey( 1 ) goes on to "c"            ', Inkey( 1 ), Asc( "c" ) )

   // A result that is not a number drops the key
   GtSetKeyFilter( {|| .T. } )
   Keyboard( "a" )
   s_Check( 'Logical result drops the key         ', Inkey(), 0 )

   // The block gets the key as the event mask makes it
   GtSetKeyFilter( {| nKey | nSeen := nKey, nKey } )
   Keyboard( "" )
   KeyPut( nCode )
   s_Check( 'Without INKEY_EXT Inkey() gives      ', Inkey(), K_CTRL_F1 )
   s_Check( 'and the block got K_CTRL_F1          ', nSeen, K_CTRL_F1 )
   KeyPut( nCode )
   s_Check( 'With INKEY_EXT Inkey() gives         ', Inkey( NIL, INKEY_KEYBOARD + INKEY_EXT ), nCode )
   s_Check( 'and the block got the extended code  ', nSeen, nCode )

   // Without a block the filter is removed
   s_Check( 'GtSetKeyFilter() is NIL              ', GtSetKeyFilter(), NIL )
   Keyboard( "a" )
   s_Check( 'Without a filter "a" stays "a"       ', Inkey(), Asc( "a" ) )
   GtSetKeyFilter( bUpper )
   GtSetKeyFilter( NIL )
   Keyboard( "a" )
   s_Check( 'NIL removes the filter too           ', Inkey(), Asc( "a" ) )

   s_Check( 'Argument error 1102: string          ', s_ErrorCode( {|| GtSetKeyFilter( "x" ) } ), 1102 )
   s_Check( 'Argument error 1102: number          ', s_ErrorCode( {|| GtSetKeyFilter( 1 ) } ), 1102 )

   // No filter stays after the example
   GtSetKeyFilter()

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
