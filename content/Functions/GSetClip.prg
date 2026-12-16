/*
 * $DOC$
 * $NAME$
 * GSetClip()
 *
 * $ONELINER$
 * Limit drawing in pixels to a rectangle of the window
 *
 * $SYNTAX$
 * GSetClip( nTop, nLeft, nBottom, nRight ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`, `nBottom`, `nRight`: the rectangle in pixels, counted
 * from 0 at the top left corner of the window. The pixels of the bottom
 * row and of the right column are part of the rectangle. The corners can
 * come in any order: the driver keeps the smaller row as the top and the
 * smaller column as the left.
 *
 * Four zeros remove the limit, the drawing goes to the whole window again.
 *
 * A number with a fraction is cut to its whole part.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * After GSetClip(), GPutPixel(), GLine(), GRect(), GEllipse(),
 * GFloodFill() and GWriteAt() change only the pixels inside the
 * rectangle. The parts of a drawing outside it are cut off. GFloodFill()
 * does not spread past its border.
 *
 * The rectangle may reach past the window or lie wholly outside it. The
 * drawing then changes only the pixels that are both in the rectangle and
 * on the window, or none at all. GGetClip() returns the rectangle as it
 * was given, with the corners in order.
 *
 * The limit does not touch the text cells. DispOutAt() and the other text
 * output write to the whole screen. GGetPixel() reads every pixel of the
 * window. GtDispImage() keeps to the rectangle only in GTXWC.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW keep the rectangle. GTWVT counts the
 *   pixels at a display scale of 100 %, as its other drawing functions do.
 * - GTGLFW, GTSDL3 and GTWVT start with the whole window as the rectangle.
 *   When the driver makes a new drawing surface, for example for a new
 *   number of rows or columns, it sets the whole window again and the
 *   rectangle of the program is lost. GTXWC starts with no limit and keeps
 *   the rectangle.
 * - GTANSI draws no pixels, keeps nothing and does nothing.
 *
 * $NOTES$
 * GSetClip() is not MSetClip(). MSetClip() holds the mouse pointer in an
 * area, GSetClip() limits the drawing.
 *
 * Four zeros always mean no limit. A rectangle of the single pixel 0, 0
 * cannot be set.
 *
 * A program that changes the rectangle for a while reads the old one first
 * with GGetClip() and gives it back with GSetClip() at the end.
 *
 * GSetClip() needs a screen driver. Without one it raises error 1901
 * before it looks at the arguments. An argument that is missing or not a
 * number raises argument error 1102, and the rectangle stays as it was.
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
 * GGetClip(), GWriteAt(), GLine(), GRect(), GFloodFill(), GDispBegin(), MSetClip(), GtDispImage(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aOld := GGetClip()
   LOCAL lGraphic := GtIsGraphic()
   LOCAL nBottom, nRight, nColor, nOutsideBefore, nInside, nOutside

   s_Check( 'GSetClip() gives NIL                 ', GSetClip( 10, 20, 50, 100 ), NIL )

   IF lGraphic
      s_Check( 'GGetClip() reads the rectangle       ', s_Text( GGetClip() ), "10,20,50,100" )

      GSetClip( 50, 100, 10, 20 )
      s_Check( 'The corners in any order             ', s_Text( GGetClip() ), "10,20,50,100" )

      GSetClip( 10.7, 20.2, 50.9, 100.5 )
      s_Check( 'Fractions are cut                    ', s_Text( GGetClip() ), "10,20,50,100" )

      // a filled rectangle larger than the clip, in the lower right corner
      nBottom := GtGetScreenHeight() - 10
      nRight := GtGetScreenWidth() - 10
      nColor := GMakeColor( 255, 0, 255 )
      nOutsideBefore := GGetPixel( nBottom - 50, nRight - 100 )

      GSetClip( nBottom - 40, nRight - 80, nBottom, nRight )
      GRect( nBottom - 60, nRight - 120, nBottom, nRight, nColor, .T. )
      nInside := GGetPixel( nBottom - 20, nRight - 40 )
      nOutside := GGetPixel( nBottom - 50, nRight - 100 )

      s_Check( 'A pixel inside is drawn              ', nInside, nColor )
      s_Check( 'A pixel outside stays                ', nOutside, nOutsideBefore )
   ELSE
      // a text driver keeps no rectangle
      s_Check( 'A text driver gives zeros            ', s_Text( GGetClip() ), "0,0,0,0" )
   ENDIF

   GSetClip( 0, 0, 0, 0 )
   s_Check( 'Four zeros remove the limit          ', s_Text( GGetClip() ), "0,0,0,0" )

   GSetClip( 1, 2, 3, 4 )
   s_Check( 'No argument: error 1102              ', s_ErrorCode( {|| GSetClip() } ), 1102 )
   s_Check( 'Three arguments: error 1102          ', s_ErrorCode( {|| GSetClip( 5, 6, 7 ) } ), 1102 )
   s_Check( 'NIL nRight: error 1102               ', s_ErrorCode( {|| GSetClip( 5, 6, 7, NIL ) } ), 1102 )
   s_Check( 'String nTop: error 1102              ', s_ErrorCode( {|| GSetClip( "5", 6, 7, 8 ) } ), 1102 )
   IF lGraphic
      s_Check( 'An error keeps the rectangle         ', s_Text( GGetClip() ), "1,2,3,4" )
   ENDIF

   // the rectangle from the start of the program
   GSetClip( aOld[ 1 ], aOld[ 2 ], aOld[ 3 ], aOld[ 4 ] )
   s_Check( 'The old rectangle is back            ', s_Text( GGetClip() ), s_Text( aOld ) )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

RETURN

STATIC FUNCTION s_Text( aClip )

   LOCAL cText := ""
   LOCAL nIndex

   FOR nIndex := 1 TO Len( aClip )
      cText := cText + IIF( nIndex > 1, ",", "" ) + LTrim( Str( aClip[ nIndex ] ) )
   NEXT

RETURN cText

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
