/*
 * $DOC$
 * $NAME$
 * MShow()
 *
 * $ONELINER$
 * Show the mouse pointer
 *
 * $SYNTAX$
 * MShow() --> NIL
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * MShow() shows the pointer of the mouse over the window. It does the same
 * as MSetCursor( .T. ): it sets the flag of the visible pointer to `.T.`
 * and asks the screen driver to show the pointer. MSetCursor() returns
 * the flag, so after MShow() it returns `.T.`.
 *
 * The calls do not nest. There is no counter: one MShow() shows the
 * pointer after any number of MHide() calls, and MShow() on a visible
 * pointer changes nothing.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW show the pointer over the window again.
 *   GTWVT calls the Windows counter of the pointer only when the state
 *   changes, so repeated calls do not pile up.
 * - GTANSI cannot show or hide the pointer of a terminal or a console and
 *   does nothing. The flag still changes, so MSetCursor() returns `.T.`.
 *
 * The pointer is visible when the program starts.
 *
 * $NOTES$
 * MShow() is about the pointer, not about the events of the mouse. It does
 * not change GtIsMouse() or MPresent(), and it works also after
 * GtSetMouse( .F. ). SetCursor() is the cursor of the text, not the pointer
 * of the mouse.
 *
 * MSaveState() keeps the flag, MRestState() sets it back, and MState()
 * reports it.
 *
 * An argument given to MShow() is ignored.
 *
 * MShow() needs a screen driver. Without one it raises error 1901.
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
 * MHide(), MSetCursor(), MPresent(), GtSetMouse(), GtIsMouse()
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

   MHide()
   s_Check( 'MShow() gives NIL               ', MShow(), NIL )
   s_Check( 'Pointer flag on                 ', MSetCursor(), .T. )

   MShow()
   s_Check( 'MShow() twice: still on         ', MSetCursor(), .T. )

   MHide()
   MHide()
   MShow()
   s_Check( 'One MShow() after two MHide()   ', MSetCursor(), .T. )

   s_Check( 'GtIsMouse() not changed         ', GtIsMouse(), lMouse )
   s_Check( 'MPresent() not changed          ', MPresent(), lPresent )

   GtSetMouse( .F. )
   MHide()
   MShow()
   s_Check( 'Works with GtSetMouse( .F. )    ', MSetCursor(), .T. )
   GtSetMouse( lMouse )

   s_Check( 'An argument is ignored          ', s_ErrorCode( {|| MShow( "x" ) } ), 0 )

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
