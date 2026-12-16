/*
 * $DOC$
 * $NAME$
 * MSetBounds()
 *
 * $ONELINER$
 * Set the region of the screen the mouse position is held in
 *
 * $SYNTAX$
 * MSetBounds( [nTop], [nLeft], [nBottom], [nRight] ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the first row and column of the region. Omitted or
 * NIL is 0.
 *
 * `nBottom`, `nRight`: the last row and column of the region. Omitted or
 * NIL is the last row or column of the screen, MaxRow() or MaxCol().
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * MSetBounds() sets the region of the screen, in rows and columns, that
 * the position of the mouse is held in. MSetBounds() without arguments
 * gives the whole screen back. The program starts with the whole screen.
 *
 * The edges are put in order and on the screen:
 *
 * - A number below 0 becomes 0. A number past the screen becomes MaxRow()
 *   or MaxCol().
 * - When `nTop` is greater than `nBottom` the two change places. The same
 *   goes for `nLeft` and `nRight`.
 * - A bottom or a right edge on the edge of the screen is kept as "the
 *   edge of the screen". When the screen grows later, the region grows
 *   with it. A smaller number is kept as it is and is cut to the screen
 *   when the screen becomes smaller.
 *
 * The region does not hold the real pointer of the mouse. The pointer
 * still moves over the whole window, and MSetBounds() does not move it
 * into the region. What is held is the position the program reads and
 * sets:
 *
 * - MRow() and MCol() return the nearest row and column in the region.
 *   MState() uses the same position.
 * - MSetPos() and MRestState() move the mouse to the nearest cell in the
 *   region.
 * - Alert() takes a click on a button at the held position.
 * - The events of the mouse in the keyboard buffer and GtGetMouseXY() are
 *   not held.
 *
 * MSetBounds() and MSetClip() set the same region. MSetClip() also
 * takes pixels and returns the region before. MSetBounds() returns NIL.
 * MSaveState() and MRestState() save and set the region with the
 * position and the visibility of the pointer.
 *
 * The region is kept by xDev, not by the driver, so it works the same
 * in GTWVT, GTXWC, GTSDL3, GTGLFW and GTANSI.
 *
 * $NOTES$
 * MSetBounds() needs a screen driver. Without one it raises error 1901
 * before it looks at the arguments. An argument that is given and is
 * neither NIL nor a number raises argument error 1102 and the region
 * stays as it was.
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
 * MSetClip(), MSetCursor(), MRow(), MCol(), MSetPos(), MSaveState(), GtGetMouseXY(), GtIsMouse()
 *
 * $DOCEND$
 */

#include "llibg.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'MSetBounds() gives NIL         ', MSetBounds( 5, 10, 15, 30 ), NIL )
   s_Check( 'The region is set              ', s_Region(), "5,10,15,30" )
   s_Check( 'MRow() held in the region      ', MRow() >= 5 .AND. MRow() <= 15, .T. )
   s_Check( 'MCol() held in the region      ', MCol() >= 10 .AND. MCol() <= 30, .T. )

   MSetBounds( 5, 10, 5, 10 )
   s_Check( 'One cell: MRow() is 5          ', MRow(), 5 )
   s_Check( 'One cell: MCol() is 10         ', MCol(), 10 )

   MSetBounds( 15, 30, 5, 10 )
   s_Check( 'Edges put in order             ', s_Region(), "5,10,15,30" )

   MSetBounds( -3, -3, 4, 4 )
   s_Check( 'Below 0 becomes 0              ', s_Region(), "0,0,4,4" )

   MSetBounds( NIL, NIL, 4, 6 )
   s_Check( 'NIL top and left are 0         ', s_Region(), "0,0,4,6" )

   MSetBounds( 3, 4 )
   s_Check( 'Omitted bottom and right       ', s_Region(), "3,4," + s_Num( MaxRow() ) + "," + s_Num( MaxCol() ) )

   MSetBounds( 0, 0, 999, 999 )
   s_Check( 'Past the screen is the edge    ', s_Region(), s_Whole() )

   MSetBounds( 5, 10, 15, 30 )
   MSetBounds()
   s_Check( 'No arguments: whole screen     ', s_Region(), s_Whole() )

   MSetBounds( 5, 10, 15, 30 )
   s_Check( 'Text: error 1102               ', s_ErrorCode( {|| MSetBounds( "5" ) } ), 1102 )
   s_Check( 'Fourth text: error 1102        ', s_ErrorCode( {|| MSetBounds( 1, 2, 3, "4" ) } ), 1102 )
   s_Check( 'Logical: error 1102            ', s_ErrorCode( {|| MSetBounds( .T. ) } ), 1102 )
   s_Check( 'An error keeps the region      ', s_Region(), "5,10,15,30" )

   MSetBounds()
   s_Check( 'Whole screen restored          ', s_Region(), s_Whole() )

RETURN

// The region as "top,left,bottom,right", read with MSetClip() and set again
STATIC FUNCTION s_Region()

   LOCAL aClip := MSetClip()
   LOCAL cRegion := s_Num( aClip[ LLM_CLIP_TOP ] ) + "," + s_Num( aClip[ LLM_CLIP_LEFT ] ) + ","

   cRegion += s_Num( aClip[ LLM_CLIP_BOTTOM ] ) + "," + s_Num( aClip[ LLM_CLIP_RIGHT ] )
   MSetBounds( aClip[ LLM_CLIP_TOP ], aClip[ LLM_CLIP_LEFT ], aClip[ LLM_CLIP_BOTTOM ], aClip[ LLM_CLIP_RIGHT ] )

RETURN cRegion

// The whole screen as "top,left,bottom,right"
STATIC FUNCTION s_Whole()

RETURN "0,0," + s_Num( MaxRow() ) + "," + s_Num( MaxCol() )

STATIC FUNCTION s_Num( nValue )

RETURN LTrim( Str( nValue ) )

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
