/*
 * $DOC$
 * $NAME$
 * MLeftDown()
 *
 * $ONELINER$
 * Check whether the left mouse button is held down
 *
 * $SYNTAX$
 * MLeftDown() --> lIsPressed
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the screen driver holds the left button as pressed, `.F.`
 * when it is up, when the mouse is switched off or when the driver has no
 * mouse.
 *
 * $DESCRIPTION$
 * MLeftDown() asks the screen driver for the state of the left button. It
 * does not read a key from the keyboard buffer and does not wait.
 *
 * The state comes from the mouse events the driver has read so far, it is
 * not read from the mouse at the moment of the call. The drivers read their
 * events when the program asks for keys, with Inkey() or NextKey() for
 * example, and at some other times. A loop that waits for the button to go
 * up must therefore let the driver read events, for example with Inkey()
 * and a short time.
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
 * A press of the left button is put into the keyboard buffer as
 * `K_LBUTTONDOWN` and its release as `K_LBUTTONUP`. The second press of a
 * double click comes as `K_LDBLCLK` in place of `K_LBUTTONDOWN`. Inkey()
 * returns these keys when its event mask holds `INKEY_LDOWN` and
 * `INKEY_LUP`, as the default mask `INKEY_ALL` does. MDblClk() gives the
 * time of a double click.
 *
 * $NOTES$
 * There is no function for the middle button. Its press comes to Inkey()
 * as `K_MBUTTONDOWN`, its release as `K_MBUTTONUP` and its double click as
 * `K_MDBLCLK`, all with the event mask `INKEY_MMIDDLE`.
 *
 * With GtSetSelectCopy( .T. ) a press of the left button can start a
 * selection of text. Such a press is not put into the keyboard buffer.
 * GTSDL3 and GTGLFW also do not count it as held, GTXWC and GTWVT return
 * `.T.` while the selection is made.
 *
 * MLeftDown() only reads the state. An argument given to it is ignored.
 *
 * MLeftDown() needs a screen driver. Without one it raises error 1901.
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
 * MRightDown(), MDblClk(), MState(), NumButtons(), GtSetMouse(), GtIsMouse()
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
   s_Check( 'MLeftDown() is logical          ', ValType( MLeftDown() ), "L" )
   s_Check( 'An argument raises no error     ', s_ErrorCode( {|| MLeftDown( "x" ) } ), 0 )

   // let the driver read its events, without waiting
   Inkey()
   s_Check( 'Still logical after Inkey()     ', ValType( MLeftDown() ), "L" )

   s_Check( 'K_LBUTTONDOWN is 1002           ', K_LBUTTONDOWN, 1002 )
   s_Check( 'K_LBUTTONUP is 1003             ', K_LBUTTONUP, 1003 )
   s_Check( 'K_LDBLCLK is 1006               ', K_LDBLCLK, 1006 )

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
