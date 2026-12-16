/*
 * $DOC$
 * $NAME$
 * GDrawMode()
 *
 * $ONELINER$
 * Set or read how drawing in pixels changes the pixels
 *
 * $SYNTAX$
 * GDrawMode( [nMode] ) --> nOldMode
 *
 * $ARGUMENTS$
 * `nMode`: the new mode, one of the constants of `gfxdef.ch`:
 *
 * - `GFX_MODE_SOLID` (1): a drawn pixel takes the color of the drawing.
 * - `GFX_MODE_XOR` (2): a drawn pixel takes its old color combined with
 *   the color of the drawing by an exclusive OR of the bits.
 *
 * Without `nMode`, with NIL or with any other number the mode stays as it
 * is. A number with a fraction is cut to its whole part.
 *
 * $RETURNS$
 * The mode from before the call. GTWVT and GTSDL3 always return
 * `GFX_MODE_SOLID`. GTANSI returns 0.
 *
 * $DESCRIPTION$
 * GDrawMode() decides how GPutPixel(), GLine(), GRect(), GEllipse(),
 * GFloodFill() and GWriteAt() put their color on the pixels. A driver
 * starts in `GFX_MODE_SOLID`.
 *
 * In `GFX_MODE_XOR` the same drawing done twice gives the old pixels back.
 * A program can draw a marker over a picture and later remove it without
 * saving what was under it. GFloodFill() in this mode gives the area its
 * old color combined with the new one.
 *
 * - GTGLFW and GTXWC take both modes. They use the mode also for the
 *   characters of GWriteAt().
 * - GTWVT and GTSDL3 draw only in `GFX_MODE_SOLID`. They do not change the
 *   mode and return `GFX_MODE_SOLID` for every `nMode`.
 * - GTANSI draws no pixels, changes nothing and returns 0.
 *
 * $NOTES$
 * `nOld := GDrawMode( GFX_MODE_XOR )` sets the mode and keeps the old one,
 * `GDrawMode( nOld )` gives it back. In GTANSI the old mode is 0, and
 * `GDrawMode( 0 )` changes nothing.
 *
 * To see whether the driver took the mode, read it with `GDrawMode()`
 * after the change.
 *
 * GDrawMode() needs a screen driver. Without one it raises error 1901
 * before it looks at the argument. `nMode` that is not a number or NIL
 * raises argument error 1102.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * gfxdef.ch
 *
 * $SEEALSO$
 * GMakeColor(), GWriteAt(), GSetClip(), GLine(), GRect(), GPutPixel(), GtIsGraphic()
 *
 * $DOCEND$
 */

#include "gfxdef.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nOld := GDrawMode()
   LOCAL lGraphic := GtIsGraphic()
   LOCAL nMode, nY, nX, nWhite, nBefore, nChanged, nBack

   s_Check( 'GDrawMode() gives a number           ', ValType( nOld ), "N" )
   s_Check( 'NIL changes nothing                  ', GDrawMode( NIL ), nOld )
   s_Check( 'An unknown mode changes nothing      ', GDrawMode( 99 ), nOld )

   IF lGraphic
      GDrawMode( GFX_MODE_SOLID )
      s_Check( 'GFX_MODE_SOLID is taken              ', GDrawMode(), GFX_MODE_SOLID )
      s_Check( 'The result is the old mode           ', GDrawMode( GFX_MODE_XOR ), GFX_MODE_SOLID )

      // GTGLFW and GTXWC take GFX_MODE_XOR, GTWVT and GTSDL3 stay in GFX_MODE_SOLID
      nMode := GDrawMode()
      s_Check( 'GFX_MODE_XOR or GFX_MODE_SOLID       ', nMode == GFX_MODE_XOR .OR. nMode == GFX_MODE_SOLID, .T. )

      IF nMode == GFX_MODE_XOR
         // the same pixel drawn twice in XOR gets its old color back
         nY := GtGetScreenHeight() - 20
         nX := 20
         nWhite := GMakeColor( 255, 255, 255 )
         nBefore := GGetPixel( nY, nX )
         GPutPixel( nY, nX, nWhite )
         nChanged := GGetPixel( nY, nX )
         GPutPixel( nY, nX, nWhite )
         nBack := GGetPixel( nY, nX )
         s_Check( 'The first drawing changes the pixel  ', !( nChanged == nBefore ), .T. )
         s_Check( 'The second gives the old color back  ', nBack, nBefore )
      ENDIF
   ELSE
      // a text driver has no pixels
      s_Check( 'A text driver gives 0                ', GDrawMode( GFX_MODE_XOR ), 0 )
   ENDIF

   s_Check( 'String mode: error 1102              ', s_ErrorCode( {|| GDrawMode( "1" ) } ), 1102 )
   s_Check( 'Logical mode: error 1102             ', s_ErrorCode( {|| GDrawMode( .T. ) } ), 1102 )
   s_Check( 'NIL mode is allowed                  ', s_ErrorCode( {|| GDrawMode( NIL ) } ), 0 )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )

   IF lGraphic .AND. GDrawMode() == GFX_MODE_XOR
      // a text drawn in XOR, then drawn again: it appears and goes away
      nY := GtGetScreenHeight() - 60
      GWriteAt( nY, 20, "Drawn in XOR, gone after 2 seconds", GMakeColor( 255, 255, 0 ) )
      Inkey( 2 )
      GWriteAt( nY, 20, "Drawn in XOR, gone after 2 seconds", GMakeColor( 255, 255, 0 ) )
   ENDIF

   // the mode from the start of the program
   GDrawMode( nOld )
   s_Check( 'The old mode is back                 ', GDrawMode(), nOld )

   Inkey( 10 )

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
