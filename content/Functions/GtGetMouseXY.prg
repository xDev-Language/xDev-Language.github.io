/*
 * $DOC$
 * $NAME$
 * GtGetMouseXY()
 *
 * $ONELINER$
 * Get the position of the mouse on the window in pixels
 *
 * $SYNTAX$
 * GtGetMouseXY( @nX, @nY ) --> NIL
 *
 * $ARGUMENTS$
 * `@nX`: a variable passed by reference. It receives the distance of the
 * mouse from the left edge of the text area in pixels.
 *
 * `@nY`: a variable passed by reference. It receives the distance of the
 * mouse from the top edge of the text area in pixels.
 *
 * $RETURNS$
 * NIL. The position comes in `nX` and `nY`, two whole numbers.
 *
 * $DESCRIPTION$
 * GtGetMouseXY() gives the position of the mouse in pixels, finer than
 * MRow() and MCol(), which give the cell. The pixels are the pixels of
 * the text area, the same units as GtGetFontWidth() and GtGetFontSize().
 * In the graphic drivers `Int( nX / GtGetFontWidth() )` is therefore the
 * column under the mouse and `Int( nY / GtGetFontSize() )` the row.
 *
 * The drivers:
 *
 * - GTWVT gives logical pixels of 1/96 inch, counted from the top left
 *   corner of the text, without the margin around it. It keeps the
 *   position of the last mouse message of the window. The position is
 *   updated only while the mouse is on (GtSetMouse( .T. )) and no text is
 *   being marked for copying.
 * - GTXWC asks the display for the pointer at the moment of the call and
 *   gives pixels of the window. When the pointer is outside the window
 *   the numbers can be negative or larger than the window. The call also
 *   updates the cell that MRow() and MCol() return.
 * - GTSDL3 gives the pixels of the text area as it is drawn, from the
 *   last mouse event of the window. It updates the position while the
 *   mouse is on or a selection is being made.
 * - GTGLFW gives the pixels of the text area from the last mouse event,
 *   kept inside the text area, so 0 or more and less than its width and
 *   height. It updates the position while the mouse is on or a selection
 *   is being made.
 * - GTANSI has no pixels and gives 0 and 0.
 *
 * A driver that keeps the last event shows where the mouse was when the
 * window last saw it. Inkey() and the other functions that read keys
 * also read the mouse events of the window.
 *
 * $NOTES$
 * An argument that is not passed by reference keeps its value. No error
 * is raised, also not for missing arguments or arguments of another type.
 * GtGetMouseXY() cannot move the mouse.
 *
 * GtGetMouseXY() needs a screen driver. Without one it raises error 1901.
 *
 * The example does not move the mouse. It checks the types of the
 * results, and the exact values only in a text driver.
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
 * GtGetFontWidth(), GtGetFontSize(), GtIsGraphic(), GtGetWindowWidth(), GtGetWindowHeight()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nX := -1
   LOCAL nY := -1
   LOCAL nOther := -1

   s_Check( 'GtGetMouseXY( @nX, @nY ) is NIL     ', GtGetMouseXY( @nX, @nY ), NIL )
   s_Check( 'nX is a number                      ', ValType( nX ), "N" )
   s_Check( 'nY is a number                      ', ValType( nY ), "N" )
   s_Check( 'nX is a whole number                ', nX == Int( nX ), .T. )
   s_Check( 'nY is a whole number                ', nY == Int( nY ), .T. )

   IF ! GtIsGraphic()
      s_Check( 'Text terminal gives 0 and 0         ', nX == 0 .AND. nY == 0, .T. )
   ENDIF

   GtGetMouseXY( nOther, nOther )
   s_Check( 'Without @ the variable keeps -1     ', nOther, -1 )

   s_Check( 'No arguments: no error              ', s_ErrorCode( {|| GtGetMouseXY() } ), 0 )
   s_Check( 'Text arguments: no error            ', s_ErrorCode( {|| GtGetMouseXY( "x", "y" ) } ), 0 )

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
