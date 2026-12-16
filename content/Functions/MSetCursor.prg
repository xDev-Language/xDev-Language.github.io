/*
 * $DOC$
 * $NAME$
 * MSetCursor()
 *
 * $ONELINER$
 * Show or hide the mouse pointer and return its old visibility
 *
 * $SYNTAX$
 * MSetCursor( [lVisible] ) --> lWasVisible
 *
 * $ARGUMENTS$
 * `lVisible`: `.T.` shows the pointer of the mouse over the window,
 * `.F.` hides it. Omitted or NIL changes nothing.
 *
 * $RETURNS$
 * `.T.` when the pointer was visible before the call, `.F.` when it was
 * hidden.
 *
 * $DESCRIPTION$
 * MSetCursor() keeps the visibility of the pointer in xDev and passes a
 * new value to the driver. MSetCursor() without an argument only reads
 * it. The program starts with `.T.`.
 *
 * MShow() is the same as MSetCursor( .T. ) and MHide() the same as
 * MSetCursor( .F. ), only without the result. MSaveState() and
 * MRestState() save and set the visibility, MState() returns it.
 *
 * The result is the value xDev keeps, not a question to the driver:
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW hide the pointer while it is over the
 *   window and show it again.
 * - GTSDL3 hides and shows the pointer for all its windows at once.
 * - GTANSI has no pointer to hide and does nothing, but MSetCursor()
 *   still keeps and returns the value.
 *
 * MSetCursor() does not switch the mouse off. A hidden pointer still
 * moves, clicks and reports its position. GtSetMouse() switches the
 * events of the mouse off.
 *
 * $NOTES$
 * MSetCursor() is about the pointer of the mouse. SetCursor() sets the
 * shape of the cursor of the text.
 *
 * MSetCursor() needs a screen driver. Without one it raises error 1901
 * before it looks at the argument. An argument that is neither NIL nor a
 * logical value raises argument error 1102 and the visibility stays as
 * it was.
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
 * MShow(), MHide(), MSetBounds(), MSetClip(), GtSetMouse(), GtIsMouse()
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

   s_Check( 'MSetCursor() is logical        ', ValType( lOld ), "L" )
   s_Check( 'Visible at the start           ', lOld, .T. )

   s_Check( 'Hide: the old value is .T.     ', MSetCursor( .F. ), .T. )
   s_Check( 'Hidden now                     ', MSetCursor(), .F. )
   s_Check( 'NIL changes nothing            ', MSetCursor( NIL ), .F. )
   s_Check( 'Still hidden                   ', MSetCursor(), .F. )
   s_Check( 'Show: the old value is .F.     ', MSetCursor( .T. ), .F. )
   s_Check( 'Visible now                    ', MSetCursor(), .T. )

   MHide()
   s_Check( 'MHide() hides                  ', MSetCursor(), .F. )
   MShow()
   s_Check( 'MShow() shows                  ', MSetCursor(), .T. )

   s_Check( 'Number: error 1102             ', s_ErrorCode( {|| MSetCursor( 1 ) } ), 1102 )
   s_Check( 'Text: error 1102               ', s_ErrorCode( {|| MSetCursor( "Y" ) } ), 1102 )
   s_Check( 'An error keeps the visibility  ', MSetCursor(), .T. )

   MSetCursor( lOld )
   s_Check( 'Visibility restored            ', MSetCursor(), lOld )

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
