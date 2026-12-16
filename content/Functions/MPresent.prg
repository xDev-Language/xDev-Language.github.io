/*
 * $DOC$
 * $NAME$
 * MPresent()
 *
 * $ONELINER$
 * Check whether the screen driver reports the mouse
 *
 * $SYNTAX$
 * MPresent() --> lIsPresent
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the screen driver reports the mouse to the program, `.F.`
 * when it does not.
 *
 * $DESCRIPTION$
 * MPresent() asks the screen driver about the mouse. The answer depends
 * on the driver, not on a device found on the computer.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW return the state of GtSetMouse(), the
 *   same value as GtIsMouse(). They start with `.T.`, GtSetMouse( .F. )
 *   makes MPresent() return `.F.` and GtSetMouse( .T. ) makes it return
 *   `.T.` again.
 * - GTANSI decides once, when the screen starts. On Windows MPresent()
 *   returns `.T.` when the input is a console that takes the events of the
 *   mouse and the console counts at least one button. On Linux it returns
 *   `.T.` when the output is a terminal, the input could be switched to
 *   raw mode and the request to report the mouse was written without an
 *   error. The terminal is not asked whether it really reports the mouse.
 *   So with the input redirected MPresent() returns `.F.`, and on Linux
 *   also with the output redirected. GtSetMouse() does not change it. In GTANSI MPresent() is `.T.` exactly
 *   when NumButtons() is greater than 0.
 *
 * $NOTES$
 * MPresent() does not depend on the pointer. MShow() and MHide() do not
 * change it.
 *
 * When MPresent() returns `.F.`, MState() reports no mouse.
 *
 * An argument given to MPresent() is ignored.
 *
 * MPresent() needs a screen driver. Without one it raises error 1901.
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
 * MShow(), MHide(), GtIsMouse(), GtSetMouse(), NumButtons(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lPresent := MPresent()
   LOCAL lMouse := GtIsMouse()
   LOCAL lOld := MSetCursor()

   s_Check( 'MPresent() is logical           ', ValType( lPresent ), "L" )
   s_Check( 'In a window as GtIsMouse()      ', IIF( GtIsGraphic(), lPresent == lMouse, .T. ), .T. )
   s_Check( 'In a terminal as NumButtons()   ', IIF( GtIsGraphic(), .T., lPresent == ( NumButtons() > 0 ) ), .T. )

   MHide()
   s_Check( 'MHide() does not change it      ', MPresent(), lPresent )
   MShow()
   s_Check( 'MShow() does not change it      ', MPresent(), lPresent )
   MSetCursor( lOld )

   GtSetMouse( .F. )
   s_Check( 'Off in a window after .F.       ', IIF( GtIsGraphic(), MPresent(), .F. ), .F. )
   GtSetMouse( .T. )
   s_Check( 'On in a window after .T.        ', IIF( GtIsGraphic(), MPresent(), .T. ), .T. )
   GtSetMouse( lMouse )
   s_Check( 'State restored                  ', MPresent(), lPresent )

   s_Check( 'An argument is ignored          ', s_ErrorCode( {|| MPresent( 1 ) } ), 0 )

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
