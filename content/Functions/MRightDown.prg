/*
 * $DOC$
 * $NAME$
 * MRightDown()
 *
 * $ONELINER$
 * Check whether the right mouse button is held down
 *
 * $SYNTAX$
 * MRightDown() --> lIsPressed
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the screen driver holds the right button as pressed, `.F.`
 * when it is up, when the mouse is switched off or when the driver has no
 * mouse.
 *
 * $DESCRIPTION$
 * MRightDown() asks the screen driver for the state of the right button.
 * It does not read a key from the keyboard buffer and does not wait. It
 * works as MLeftDown() does for the left button.
 *
 * The state comes from the mouse events the driver has read so far, it is
 * not read from the mouse at the moment of the call. The drivers read their
 * events when the program asks for keys, with Inkey() or NextKey() for
 * example, and at some other times.
 *
 * - GTSDL3, GTGLFW and GTXWC keep the state from the press and the release
 *   events of their window.
 * - GTWVT asks Windows for the state of the button that goes with the
 *   window messages read so far.
 * - GTANSI keeps the state from the mouse events of the terminal or of the
 *   console of Windows. Without such events the result stays `.F.`.
 *
 * With GtSetMouse( .F. ) GTWVT, GTXWC, GTSDL3 and GTGLFW return `.F.`.
 * GTANSI does not depend on GtSetMouse().
 *
 * A press of the right button is put into the keyboard buffer as
 * `K_RBUTTONDOWN` and its release as `K_RBUTTONUP`. The second press of a
 * double click comes as `K_RDBLCLK` in place of `K_RBUTTONDOWN`. Inkey()
 * returns these keys when its event mask holds `INKEY_RDOWN` and
 * `INKEY_RUP`, as the default mask `INKEY_ALL` does. MDblClk() gives the
 * time of a double click.
 *
 * $NOTES$
 * There is no function for the middle button. Its press comes to Inkey()
 * as `K_MBUTTONDOWN`, its release as `K_MBUTTONUP` and its double click as
 * `K_MDBLCLK`, all with the event mask `INKEY_MMIDDLE`. NumButtons() tells
 * how many buttons the mouse has.
 *
 * MRightDown() only reads the state. An argument given to it is ignored.
 *
 * MRightDown() needs a screen driver. Without one it raises error 1901.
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
 * MLeftDown(), MDblClk(), MState(), NumButtons(), GtSetMouse(), GtIsMouse()
 *
 * $DOCEND$
 */

#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // the button may be up or down, only the type is checked
   s_Check( 'MRightDown() is logical         ', ValType( MRightDown() ), "L" )
   s_Check( 'An argument raises no error     ', s_ErrorCode( {|| MRightDown( 1 ) } ), 0 )

   // let the driver read its events, without waiting
   Inkey()
   s_Check( 'Still logical after Inkey()     ', ValType( MRightDown() ), "L" )

   s_Check( 'K_RBUTTONDOWN is 1004           ', K_RBUTTONDOWN, 1004 )
   s_Check( 'K_RBUTTONUP is 1005             ', K_RBUTTONUP, 1005 )
   s_Check( 'K_RDBLCLK is 1007               ', K_RDBLCLK, 1007 )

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
