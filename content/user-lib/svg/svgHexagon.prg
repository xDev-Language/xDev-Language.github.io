/*
 * $DOC$
 * $NAME$
 * svgHexagon()
 *
 * $ONELINER$
 * Draw the outline of a regular hexagon
 *
 * $SYNTAX$
 * svgHexagon( nSvg, nCx, nCy, nR, [nType], [cColor] ) --> NIL
 *
 * $ARGUMENTS$
 * `nSvg` Drawing handle returned by `svgInit()`.
 * `nCx` Horizontal coordinate of the center.
 * `nCy` Vertical coordinate of the center.
 * `nR` Distance from the center to a corner in SVG units.
 * `nType` `SVG_HEXAGON_POINTY` (default) or `SVG_HEXAGON_FLAT` from `svg.ch`.
 * `cColor` Optional SVG stroke color. Omit it or pass `NIL` to use the pen color.
 *
 * $RETURNS$
 * `NIL`.
 *
 * $DESCRIPTION$
 * The outline uses the current pen and is centered on the boundary. The hexagon has no fill. `SVG_HEXAGON_POINTY` has a corner at the top and at the bottom, `SVG_HEXAGON_FLAT` has a flat side there. `cColor` changes only the color of this outline and does not change the pen.
 *
 * $HEADER$
 * svg.ch
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * User libraries SVG
 *
 * $SEEALSO$
 * svgPen(), svgFilledHexagon(), svgPolygon(), Draw an SVG image
 *
 * $DOCEND$
 */

#include "svg.ch"

PROCEDURE Main()

   LOCAL nSvg := svgInit( "hexagon.svg", 400, 200 )

   IF nSvg == 0
      RETURN
   ENDIF

   svgPen( nSvg, 4, "#264D73" )
   svgHexagon( nSvg, 100, 100, 80 )
   svgHexagon( nSvg, 300, 100, 80, SVG_HEXAGON_FLAT, "#C0392B" )
   svgClose( nSvg )

RETURN
