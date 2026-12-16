/*
 * $DOC$
 * $NAME$
 * GtSetResizeStep()
 *
 * $ONELINER$
 * Set whether the size of the window follows whole cells
 *
 * $SYNTAX$
 * GtSetResizeStep( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` gives the window a size of whole cells after the user
 * changed it, `.F.` lets it keep the size the user gave.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * The user can drag the edge of the window to any size, but the screen
 * has whole rows and columns. With `.T.`, the state at start, the window
 * takes the size of its cells after the change, so no empty strip stays
 * at the right and the bottom edge. With `.F.` the window keeps the size
 * the user gave and the part that is not a whole cell stays empty.
 *
 * GtIsResizeStep() returns the new state at once. A maximized window and
 * a window in full screen keep their size in every state.
 *
 * - GTWVT, GTSDL3 and GTGLFW give the window the size of its cells after
 *   every change of its size. GtSetResizeStep( .T. ) does it at once.
 *   While the user drags the edge and a block of GtSetResizeCallback()
 *   is set, GTWVT and GTSDL3 follow the mouse freely and fit the window
 *   to the cells afterwards.
 * - GTXWC asks the window manager to change the size of the window only
 *   by whole cells. In the mode of GtSetResizeFont( .T. ) the step is one
 *   pixel of every cell. The window manager decides whether it follows.
 * - GTANSI has no window and does nothing.
 *
 * $NOTES$
 * In GTWVT the state works together with GtSetResizeFont( .T. ) too: the
 * window then takes the size of the new font.
 *
 * GtSetResizeStep() needs a screen driver. Without one it raises error
 * 1901. `lOn` that is missing or not a logical value raises argument
 * error 1102, also without a screen driver.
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
 * GtIsResizeStep(), GtSetResizeFont(), GtSetResizable(), GtSetScreenSize(), GtIsMaximized(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsResizeStep()

   s_Check( 'GtSetResizeStep( .F. ) is NIL   ', GtSetResizeStep( .F. ), NIL )
   s_Check( 'Any size of the window          ', GtIsResizeStep(), .F. )

   GtSetResizeStep( .T. )
   s_Check( 'Whole cells with a window       ', GtIsResizeStep(), GtIsGraphic() )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetResizeStep() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetResizeStep( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetResizeStep( 1 ) } ), 1102 )
   s_Check( 'An error keeps the state        ', GtIsResizeStep(), GtIsGraphic() )

   GtSetResizeStep( lOld )
   s_Check( 'State restored                  ', GtIsResizeStep(), lOld )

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
