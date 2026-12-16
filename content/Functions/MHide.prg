/*
 * $DOC$
 * $NAME$
 * MHide()
 *
 * $ONELINER$
 * Hide the mouse pointer
 *
 * $SYNTAX$
 * MHide() --> NIL
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * MHide() hides the pointer of the mouse over the window. It does the same
 * as MSetCursor( .F. ): it sets the flag of the visible pointer to `.F.`
 * and asks the screen driver to hide the pointer. MSetCursor() returns
 * the flag, so after MHide() it returns `.F.`.
 *
 * The calls do not nest. There is no counter: MHide() on a hidden pointer
 * changes nothing, and one MShow() shows the pointer again after any
 * number of MHide() calls.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW hide the pointer while it is over the
 *   window. GTWVT calls the Windows counter of the pointer only when the
 *   state changes, and shows the pointer again when the window closes.
 * - GTANSI cannot show or hide the pointer of a terminal or a console and
 *   does nothing. The flag still changes, so MSetCursor() returns `.F.`.
 *
 * $NOTES$
 * MHide() is about the pointer, not about the events of the mouse. With
 * the pointer hidden the clicks, moves and wheel turns of the mouse reach
 * the program as before, and MRow(), MCol(), MLeftDown() and MRightDown()
 * work as before. MHide() does not change GtIsMouse() or MPresent().
 * GtSetMouse( .F. )
 * stops the events and does not hide the pointer. SetCursor() is the
 * cursor of the text, not the pointer of the mouse.
 *
 * MSaveState() keeps the flag, MRestState() sets it back, and MState()
 * reports it.
 *
 * An argument given to MHide() is ignored, so MHide( .T. ) also hides the
 * pointer.
 *
 * MHide() needs a screen driver. Without one it raises error 1901.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * MShow(), MSetCursor(), MPresent(), GtSetMouse(), GtIsMouse()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := MSetCursor()
   LOCAL lMouse := GtIsMouse()
   LOCAL lPresent := MPresent()

   s_Check( 'MHide() gives NIL               ', MHide(), NIL )
   s_Check( 'Pointer flag off                ', MSetCursor(), .F. )

   MHide()
   s_Check( 'MHide() twice: still off        ', MSetCursor(), .F. )

   MShow()
   s_Check( 'One MShow() shows it again      ', MSetCursor(), .T. )

   MHide()
   s_Check( 'GtIsMouse() not changed         ', GtIsMouse(), lMouse )
   s_Check( 'MPresent() not changed          ', MPresent(), lPresent )
   MShow()

   s_Check( 'An argument is ignored          ', s_ErrorCode( {|| MHide( .T. ) } ), 0 )
   s_Check( 'MHide( .T. ) also hides         ', MSetCursor(), .F. )

   MSetCursor( lOld )
   s_Check( 'State restored                  ', MSetCursor(), lOld )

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
