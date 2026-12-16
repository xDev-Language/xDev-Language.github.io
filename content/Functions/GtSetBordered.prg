/*
 * $DOC$
 * $NAME$
 * GtSetBordered()
 *
 * $ONELINER$
 * Set whether the window has a title bar and a frame
 *
 * $SYNTAX$
 * GtSetBordered( lOn ) --> NIL
 *
 * $ARGUMENTS$
 * `lOn`: `.T.` gives the window a title bar and a frame, `.F.` removes
 * them.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetBordered( .F. ) shows the window as a bare area of cells, without
 * the title bar and the frame. GtSetBordered( .T. ) gives them back.
 * GtIsBordered() returns the state.
 *
 * - GTWVT removes the title bar, the frame, the menu of the window and
 *   its buttons. The area of the cells keeps its place and size on the
 *   screen, so the window grows or shrinks around it. With `.T.` the
 *   frame comes back with the thick border to change the size only when
 *   GtIsResizable() is `.T.`. A call that changes the state opens the
 *   window when it is not open yet.
 * - GTXWC asks the window manager. The change comes a moment later, and a
 *   window manager that does not support it leaves the window as it was.
 * - GTSDL3 and GTGLFW pass the state to the window.
 * - GTANSI has no window and does nothing.
 *
 * $NOTES$
 * In GTWVT a later GtSetResizable() that changes the state gives the
 * window its title bar and frame back.
 *
 * GtSetBordered() needs a screen driver. Without one it raises an error.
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
 * GtIsBordered(), GtSetResizable(), GtSetAlwaysOnTop(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsBordered()

   s_Check( 'GtSetBordered( .F. ) gives NIL  ', GtSetBordered( .F. ), NIL )
   Inkey( 0.5 )
   s_Check( 'GtIsBordered() is logical       ', ValType( GtIsBordered() ), "L" )
   s_Check( 'Text driver keeps .F.           ', IIF( GtIsGraphic(), .F., GtIsBordered() ), .F. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetBordered() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetBordered( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtSetBordered( 0 ) } ), 1102 )

   GtSetBordered( lOld )
   Inkey( 0.5 )
   s_Check( 'State restored                  ', GtIsBordered(), lOld )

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
