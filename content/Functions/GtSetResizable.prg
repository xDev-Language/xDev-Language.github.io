/*
 * $DOC$
 * $NAME$
 * GtSetResizable()
 *
 * $ONELINER$
 * Set whether the user can change the size of the window
 *
 * $SYNTAX$
 * GtSetResizable( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` lets the user change the size of the window, `.F.` fixes
 * the size.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetResizable( .F. ) stops the user from changing the size of the
 * window with the mouse. GtSetResizable( .T. ) allows it again.
 * GtIsResizable() returns the new state at once.
 *
 * - GTWVT gives the window a frame without or with the thick border that
 *   changes the size. Before the window opens it keeps the state for the
 *   window to come.
 * - GTXWC asks the window manager to remove or give back the functions
 *   to change the size and to maximize the window. With `.F.` it also
 *   fixes the smallest and the largest size of the window to its current
 *   size.
 * - GTSDL3 and GTGLFW pass the state to the window.
 * - GTANSI has no window and does nothing.
 *
 * All four drivers with a window start with `.T.`.
 *
 * $NOTES$
 * In GTWVT a change gives the window the title bar and the frame of a
 * normal window, also after GtSetBordered( .F. ) or in full screen, and
 * shows a maximized window in its normal size.
 *
 * GtSetResizable() needs a screen driver. Without one it raises an error.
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
 * GtIsResizable(), GtSetBordered(), GtSetAlwaysOnTop(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsResizable()

   s_Check( 'GtSetResizable( .F. ) gives NIL ', GtSetResizable( .F. ), NIL )
   s_Check( 'Size fixed                      ', GtIsResizable(), .F. )

   GtSetResizable( .T. )
   s_Check( 'Size free with a window         ', GtIsResizable(), GtIsGraphic() )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetResizable() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetResizable( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetResizable( 1 ) } ), 1102 )
   s_Check( 'An error keeps the state        ', GtIsResizable(), GtIsGraphic() )

   GtSetResizable( lOld )
   s_Check( 'State restored                  ', GtIsResizable(), lOld )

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
