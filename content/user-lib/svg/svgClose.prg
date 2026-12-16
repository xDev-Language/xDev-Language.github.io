/*
 * $DOC$
 * $NAME$
 * svgClose()
 *
 * $ONELINER$
 * Finish an SVG drawing and close its file
 *
 * $SYNTAX$
 * svgClose( nSvg ) --> lWritten
 *
 * $ARGUMENTS$
 * `nSvg` Drawing handle returned by `svgInit()`.
 *
 * $RETURNS$
 * `.T.` when the whole file was written, `.F.` when it was not, for example on a full disk.
 *
 * $DESCRIPTION$
 * Writes the closing SVG tag and closes the file. Call it once after the last drawing operation.
 *
 * After `svgClose()` the handle is no longer valid. Passing it to any SVG function, `svgClose()` included, raises an argument error. A later `svgInit()` may return the same number for a new drawing.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * User libraries SVG
 *
 * $SEEALSO$
 * svgInit(), Draw an SVG image
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nSvg := svgInit( "drawing.svg", 200, 120 )

   IF nSvg == 0
      RETURN
   ENDIF

   svgFilledRect( nSvg, 20, 20, 160, 80, "#DCEAF7", 12 )
   svgClose( nSvg )

RETURN
