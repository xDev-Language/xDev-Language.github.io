/*
 * $DOC$
 * $NAME$
 * svgFilledTriangle()
 *
 * $ONELINER$
 * Draw a filled triangle
 *
 * $SYNTAX$
 * svgFilledTriangle( nSvg, nX1, nY1, nX2, nY2, nX3, nY3, cColor ) --> NIL
 *
 * $ARGUMENTS$
 * `nSvg` Drawing handle returned by `svgInit()`.
 * `nX1` Horizontal coordinate of the first corner.
 * `nY1` Vertical coordinate of the first corner.
 * `nX2` Horizontal coordinate of the second corner.
 * `nY2` Vertical coordinate of the second corner.
 * `nX3` Horizontal coordinate of the third corner.
 * `nY3` Vertical coordinate of the third corner.
 * `cColor` SVG fill color.
 *
 * $RETURNS$
 * `NIL`.
 *
 * $DESCRIPTION$
 * Writes a triangle through the three corners, filled with the supplied color. For more corners or rounded corners use `svgFilledPolygon()`.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * User libraries SVG
 *
 * $SEEALSO$
 * svgFilledPolygon(), svgFilledHexagon(), Draw an SVG image
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nSvg := svgInit( "filled-triangle.svg", 200, 200 )

   IF nSvg == 0
      RETURN
   ENDIF

   svgFilledTriangle( nSvg, 100, 20, 180, 180, 20, 180, "#264D73" )
   svgClose( nSvg )

RETURN
