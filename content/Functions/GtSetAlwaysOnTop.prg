/*
 * $DOC$
 * $NAME$
 * GtSetAlwaysOnTop()
 *
 * $ONELINER$
 * Set whether the window stays above other windows
 *
 * $SYNTAX$
 * GtSetAlwaysOnTop( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` keeps the window above the windows of other programs,
 * `.F.` returns it to the normal order.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * With `.T.` the window stays above the windows of other programs, also
 * while another program has the focus. With `.F.` other windows can cover
 * it again.
 *
 * - GTWVT changes the order of its window at once. GtSetAlwaysOnTop( .T. )
 *   opens the window when it is not open yet. Full screen keeps the state.
 * - GTXWC asks the window manager. The change comes a moment later, and a
 *   window manager that does not support it leaves the window as it was.
 * - GTSDL3 and GTGLFW pass the state to the window.
 * - GTANSI has no window and does nothing.
 *
 * A window starts in the normal order. GtIsAlwaysOnTop() returns the
 * state.
 *
 * $NOTES$
 * GtSetAlwaysOnTop() needs a screen driver. Without one it raises an
 * error. `lOn` that is missing or not a logical value raises argument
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
 * GtIsAlwaysOnTop(), GtSetBordered(), GtSetResizable(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsAlwaysOnTop()

   s_Check( 'GtSetAlwaysOnTop( .T. ) is NIL  ', GtSetAlwaysOnTop( .T. ), NIL )
   Inkey( 0.5 )
   s_Check( 'GtIsAlwaysOnTop() is logical    ', ValType( GtIsAlwaysOnTop() ), "L" )
   s_Check( 'Text driver keeps .F.           ', IIF( GtIsGraphic(), .F., GtIsAlwaysOnTop() ), .F. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetAlwaysOnTop() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetAlwaysOnTop( NIL ) } ), 1102 )
   s_Check( 'String: error 1102              ', s_ErrorCode( {|| GtSetAlwaysOnTop( "Y" ) } ), 1102 )

   GtSetAlwaysOnTop( lOld )
   Inkey( 0.5 )
   s_Check( 'State restored                  ', GtIsAlwaysOnTop(), lOld )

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
