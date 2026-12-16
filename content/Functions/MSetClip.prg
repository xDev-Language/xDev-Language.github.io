/*
 * $DOC$
 * $NAME$
 * MSetClip()
 *
 * $ONELINER$
 * Set the region the mouse position is held in and return the old one
 *
 * $SYNTAX$
 * MSetClip( [nTop], [nLeft], [nBottom], [nRight], [nMode] ) --> aOldRegion
 *
 * MSetClip( [nX1], [nY1], [nX2], [nY2], LLM_COOR_GRAPH ) --> aOldRegion
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`, `nBottom`, `nRight`: the region in rows and columns,
 * as in MSetBounds(). An omitted or NIL edge is the edge of the screen.
 *
 * `nMode`: `LLM_COOR_GRAPH` (1) gives the region in pixels. Then the
 * first four arguments are `nX1`, `nY1`, `nX2` and `nY2`: the column
 * pixel comes first, the row pixel second. Omitted, NIL,
 * `LLM_COOR_TEXT` (0) or any other number gives rows and columns.
 *
 * $RETURNS$
 * The region before the call, an array of `LLM_CLIP_LEN` (9) numbers:
 *
 * - `LLM_CLIP_X1`, `LLM_CLIP_Y1`: the first pixel of the region,
 *   left column times the width of a cell, top row times the height.
 * - `LLM_CLIP_X2`, `LLM_CLIP_Y2`: the last pixel of the region, the last
 *   pixel of the right column and of the bottom row.
 * - `LLM_CLIP_TOP`, `LLM_CLIP_LEFT`, `LLM_CLIP_BOTTOM`, `LLM_CLIP_RIGHT`:
 *   the region in rows and columns, always numbers, cut to the screen as
 *   it is now.
 * - `LLM_CLIP_COOR_TYPE`: `LLM_COOR_GRAPH` when the last MSetClip() was
 *   given pixels, otherwise `LLM_COOR_TEXT`.
 *
 * $DESCRIPTION$
 * MSetClip() sets the same region as MSetBounds(): the region of the
 * screen the position of the mouse is held in. MRow() and MCol() return
 * the nearest row and column in the region, MSetPos() moves the mouse to
 * the nearest cell in it. The real pointer still moves over the whole
 * window. MSetBounds() describes the region in full.
 *
 * MSetClip() without arguments returns the region and gives the whole
 * screen back.
 *
 * A cell is GtGetFontWidth() pixels wide and GtGetFontSize() pixels
 * high. When the driver gives 0 or less, as GTANSI does in a terminal, a
 * cell is 8 by 16 pixels. Pixels are turned into cells by division
 * without the rest, so any pixel of a cell stands for the whole cell.
 * The returned pixels use the size of a cell at the time of the call,
 * not the pixels given before.
 *
 * The edges are put in order and on the screen as in MSetBounds().
 *
 * MSetClip() works the same in GTWVT, GTXWC, GTSDL3, GTGLFW and GTANSI.
 * The region is kept by xDev, not by the driver.
 *
 * $NOTES$
 * `LLM_CLIP_COOR_TYPE` comes only from MSetClip(). MSetBounds() and
 * MRestState() set the region without changing it, so after
 * MSetClip( ..., LLM_COOR_GRAPH ) and MSetBounds() the next MSetClip()
 * still returns `LLM_COOR_GRAPH`.
 *
 * MSetClip() needs a screen driver. Without one it raises error 1901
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
 * llibg.ch
 *
 * $SEEALSO$
 * MSetBounds(), MSetCursor(), GtGetFontWidth(), GtGetFontSize(), GtGetMouseXY()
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

   LOCAL aOld := MSetClip()
   LOCAL aClip
   LOCAL nWidth
   LOCAL nHeight

   s_Check( 'An array of 9                  ', Len( aOld ), LLM_CLIP_LEN )
   s_Check( 'Whole screen at the start      ', s_Rows( aOld ), s_Whole() )
   s_Check( 'Given in rows and columns      ', aOld[ LLM_CLIP_COOR_TYPE ], LLM_COOR_TEXT )
   s_Check( 'X1 and Y1 are 0                ', aOld[ LLM_CLIP_X1 ] + aOld[ LLM_CLIP_Y1 ], 0 )

   // The size of a cell, from the last pixel of the screen
   nWidth := Int( ( aOld[ LLM_CLIP_X2 ] + 1 ) / ( MaxCol() + 1 ) )
   nHeight := Int( ( aOld[ LLM_CLIP_Y2 ] + 1 ) / ( MaxRow() + 1 ) )
   s_Check( 'Cell width: the font or 8      ', nWidth, IIF( GtGetFontWidth() > 0, GtGetFontWidth(), 8 ) )
   s_Check( 'Cell height: the font or 16    ', nHeight, IIF( GtGetFontSize() > 0, GtGetFontSize(), 16 ) )

   MSetClip( 5, 10, 15, 30 )
   aClip := MSetClip()
   s_Check( 'Region in rows and columns     ', s_Rows( aClip ), "5,10,15,30" )
   s_Check( 'X1 is left times the width     ', aClip[ LLM_CLIP_X1 ], 10 * nWidth )
   s_Check( 'Y1 is top times the height     ', aClip[ LLM_CLIP_Y1 ], 5 * nHeight )
   s_Check( 'X2 is the last pixel of right  ', aClip[ LLM_CLIP_X2 ], 31 * nWidth - 1 )
   s_Check( 'Y2 is the last pixel of bottom ', aClip[ LLM_CLIP_Y2 ], 16 * nHeight - 1 )

   MSetClip( 10 * nWidth, 5 * nHeight, 31 * nWidth - 1, 16 * nHeight - 1, LLM_COOR_GRAPH )
   aClip := MSetClip()
   s_Check( 'Pixels turned into cells       ', s_Rows( aClip ), "5,10,15,30" )
   s_Check( 'Given in pixels                ', aClip[ LLM_CLIP_COOR_TYPE ], LLM_COOR_GRAPH )

   MSetClip( 5, 10, 5, 10 )
   s_Check( 'One cell: MRow() is 5          ', MRow(), 5 )
   s_Check( 'One cell: MCol() is 10         ', MCol(), 10 )

   MSetBounds( 2, 3, 4, 5 )
   s_Check( 'The region of MSetBounds()     ', s_Rows( MSetClip() ), "2,3,4,5" )

   MSetClip( 15, 30, 5, 10 )
   s_Check( 'Edges put in order             ', s_Rows( MSetClip( 5, 10, 15, 30, 7 ) ), "5,10,15,30" )
   s_Check( 'Mode 7 is rows and columns     ', MSetClip()[ LLM_CLIP_COOR_TYPE ], LLM_COOR_TEXT )

   MSetClip( 5, 10, 15, 30 )
   s_Check( 'Text: error 1102               ', s_ErrorCode( {|| MSetClip( "5" ) } ), 1102 )
   s_Check( 'Mode as text: error 1102       ', s_ErrorCode( {|| MSetClip( 1, 2, 3, 4, "G" ) } ), 1102 )
   s_Check( 'An error keeps the region      ', s_Rows( MSetClip() ), "5,10,15,30" )
   s_Check( 'MSetClip() gave the screen back', s_Rows( MSetClip() ), s_Whole() )

   MSetBounds()

RETURN

// The region of an array of MSetClip() as "top,left,bottom,right"
STATIC FUNCTION s_Rows( aClip )

   LOCAL cRegion := s_Num( aClip[ LLM_CLIP_TOP ] ) + "," + s_Num( aClip[ LLM_CLIP_LEFT ] ) + ","

RETURN cRegion + s_Num( aClip[ LLM_CLIP_BOTTOM ] ) + "," + s_Num( aClip[ LLM_CLIP_RIGHT ] )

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
