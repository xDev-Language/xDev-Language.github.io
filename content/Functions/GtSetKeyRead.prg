/*
 * $DOC$
 * $NAME$
 * GtSetKeyRead()
 *
 * $ONELINER$
 * Set a block that Inkey() asks for a key before it reads the buffer
 *
 * $SYNTAX$
 * GtSetKeyRead( [bRead] ) --> NIL
 *
 * $ARGUMENTS$
 * `bRead`: a code block without arguments. It returns a key code, or 0
 * when it has no key. Without `bRead`, or with NIL, the block is removed.
 *
 * $RETURNS$
 * NIL. The previous block is not returned.
 *
 * $DESCRIPTION$
 * GtSetKeyRead() installs a source of keys in front of the keyboard. At
 * the start of each call Inkey() evaluates the block once, before it
 * looks at the keyboard buffer:
 *
 * - The block is called without arguments.
 * - A result other than 0 is a key. The event mask of Inkey() checks it
 *   like a key of the buffer. When the mask lets it through, Inkey()
 *   returns it at once and the buffer stays as it was. An extended code
 *   is converted to the classic code when the mask has no `INKEY_EXT`.
 * - 0, a key the mask stops, or a result that is not a number lets
 *   Inkey() read the buffer as usual.
 *
 * The block runs once per call of Inkey(), also when Inkey() does not
 * wait. When Inkey() waits, it does not ask the block again during the
 * wait. A block that always returns a key hides the keyboard, so the
 * block should return 0 when it has nothing to give.
 *
 * LastKey() returns the key of the block. NextKey() does not call the
 * block and shows the next key of the buffer. The filter of
 * GtSetKeyFilter() is not applied to the key of the block. Alert() and
 * the functions of the runtime that read keys with Inkey() call the
 * block too. While the block runs, an Inkey() inside it reads the buffer
 * without calling the block again.
 *
 * A new block replaces the old one. There is one such block for the
 * screen.
 *
 * $NOTES$
 * GtSetKeyRead() does not return the previous block and there is no
 * function that reads it. A program that sets a block for a while must
 * know which block was set before, or remove it with `GtSetKeyRead()`.
 *
 * The block works the same way in every screen driver.
 *
 * `bRead` that is not a code block and not NIL raises argument error
 * 1102. This check comes first and works also without a screen driver.
 * With a valid argument GtSetKeyRead() needs a screen driver. Without one
 * it raises error 1901.
 *
 * The example uses Keyboard() instead of keys the user presses, and
 * removes the block and the filter it sets at the end. The calls with
 * invalid arguments must raise argument error 1102. s_ErrorCode() catches
 * the error so that the example continues.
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
 * GtSetKeyFilter(), GtKeyStd(), KeyPut()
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

   LOCAL nCalls := 0
   LOCAL lNoArgument := .F.
   LOCAL nCode := s_KeyCode( EXT_KEY, KF_CTRL, KX_F1 )

   // The block gives K_F10 at its first call, then 0 so that the buffer is read
   s_Check( 'GtSetKeyRead( bRead ) is NIL         ', GtSetKeyRead( {| x | lNoArgument := ( x == NIL ), ++nCalls, IIF( nCalls == 1, K_F10, 0 ) } ), NIL )
   Keyboard( "a" )
   s_Check( 'The block comes first: K_F10         ', Inkey(), K_F10 )
   s_Check( 'The block got no argument            ', lNoArgument, .T. )
   s_Check( 'LastKey() is the key of the block    ', LastKey(), K_F10 )
   s_Check( 'NextKey() shows the buffer           ', NextKey(), Asc( "a" ) )
   s_Check( 'The block gives 0: the buffer is read', Inkey(), Asc( "a" ) )
   s_Check( 'The block ran once per Inkey()       ', nCalls, 2 )

   // The event mask checks the key of the block
   GtSetKeyRead( {|| K_LBUTTONDOWN } )
   Keyboard( "b" )
   s_Check( 'Mask stops it: the buffer is read    ', Inkey( NIL, INKEY_KEYBOARD ), Asc( "b" ) )

   // An extended code is converted without INKEY_EXT
   GtSetKeyRead( {|| nCode } )
   s_Check( 'Without INKEY_EXT Inkey() gives      ', Inkey(), K_CTRL_F1 )
   s_Check( 'With INKEY_EXT Inkey() gives         ', Inkey( NIL, INKEY_KEYBOARD + INKEY_EXT ), nCode )

   // The filter of GtSetKeyFilter() does not see the key of the block
   GtSetKeyFilter( {|| 0 } )
   GtSetKeyRead( {|| K_F1 } )
   s_Check( 'The filter does not drop it          ', Inkey(), K_F1 )
   GtSetKeyFilter()

   // A result that is not a number gives no key
   GtSetKeyRead( {|| "x" } )
   Keyboard( "c" )
   s_Check( 'Text result: the buffer is read      ', Inkey(), Asc( "c" ) )

   // Without a block the block is removed
   s_Check( 'GtSetKeyRead() is NIL                ', GtSetKeyRead(), NIL )
   Keyboard( "d" )
   s_Check( 'Without a block the buffer is read   ', Inkey(), Asc( "d" ) )
   GtSetKeyRead( {|| K_F1 } )
   GtSetKeyRead( NIL )
   s_Check( 'NIL removes the block too            ', Inkey( NIL, INKEY_KEYBOARD ), 0 )

   s_Check( 'Argument error 1102: string          ', s_ErrorCode( {|| GtSetKeyRead( "x" ) } ), 1102 )
   s_Check( 'Argument error 1102: number          ', s_ErrorCode( {|| GtSetKeyRead( 1 ) } ), 1102 )

   // No block and no filter stay after the example
   GtSetKeyRead()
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
