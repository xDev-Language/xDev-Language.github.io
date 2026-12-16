/*
 * $DOC$
 * $NAME$
 * GtSetMouse()
 *
 * $ONELINER$
 * Switch the mouse of the window on or off
 *
 * $SYNTAX$
 * GtSetMouse( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` lets the window report the mouse to the program, `.F.`
 * switches the mouse off.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetMouse( .F. ) stops the window from reporting the mouse.
 * GtSetMouse( .T. ) switches it on again. GtIsMouse() returns the new
 * state at once.
 *
 * With the mouse switched off GTWVT, GTXWC, GTSDL3 and GTGLFW put no
 * clicks, moves and wheel turns of the mouse into the keyboard buffer,
 * MLeftDown() and MRightDown() return `.F.` and MPresent() returns `.F.`.
 *
 * - GTSDL3 and GTGLFW forget the buttons held down and the double clicks
 *   begun when the mouse goes off.
 * - GTXWC and GTGLFW also end a selection of text made with the mouse.
 * - GTANSI has no window and does nothing. Its GtIsMouse() stays `.F.`.
 *
 * All four drivers with a window start with `.T.`.
 *
 * $NOTES$
 * GtSetMouse() does not show or hide the pointer of the mouse. MShow()
 * and MHide() do that.
 *
 * GtSetMouse() needs a screen driver. Without one it raises error 1901.
 * `lOn` that is missing or not a logical value raises argument error
 * 1102, also without a screen driver.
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
 * GtIsMouse(), GtSetSelectCopy(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsMouse()

   s_Check( 'GtSetMouse( .F. ) gives NIL     ', GtSetMouse( .F. ), NIL )
   s_Check( 'Mouse off                       ', GtIsMouse(), .F. )
   s_Check( 'No left button with mouse off   ', MLeftDown(), .F. )
   s_Check( 'MPresent() .F. with a window    ', IIF( GtIsGraphic(), MPresent(), .F. ), .F. )

   GtSetMouse( .T. )
   s_Check( 'Mouse on with a window          ', GtIsMouse(), GtIsGraphic() )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetMouse() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetMouse( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetMouse( 1 ) } ), 1102 )
   s_Check( 'An error keeps the state        ', GtIsMouse(), GtIsGraphic() )

   GtSetMouse( lOld )
   s_Check( 'State restored                  ', GtIsMouse(), lOld )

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
