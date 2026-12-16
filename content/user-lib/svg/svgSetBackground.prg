/*
 * $DOC$
 * $NAME$
 * svgSetBackground()
 *
 * $ONELINER$
 * Fill the whole image with a color
 *
 * $SYNTAX$
 * svgSetBackground( nSvg, cColor ) --> NIL
 *
 * $ARGUMENTS$
 * `nSvg` Drawing handle returned by `svgInit()`.
 * `cColor` SVG fill color.
 *
 * $RETURNS$
 * `NIL`.
 *
 * $DESCRIPTION$
 * Writes a rectangle that covers the whole image, in pixels or in the coordinates of `nViewSize`. Call it first: it covers everything drawn before it. Without a background the image is transparent.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * User libraries SVG
 *
 * $SEEALSO$
 * svgInit(), svgFilledRect(), Draw an SVG image
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nSvg := svgInit( "background.svg", 200, 200 )

   IF nSvg == 0
      RETURN
   ENDIF

   svgSetBackground( nSvg, "#F2F2F2" )
   svgFilledCircle( nSvg, 100, 100, 70, "#264D73" )
   svgClose( nSvg )

RETURN
