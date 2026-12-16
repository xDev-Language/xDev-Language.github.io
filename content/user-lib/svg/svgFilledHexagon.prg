/*
 * $DOC$
 * $NAME$
 * svgFilledHexagon()
 *
 * $ONELINER$
 * Draw a filled regular hexagon
 *
 * $SYNTAX$
 * svgFilledHexagon( nSvg, nCx, nCy, nR, cColor, [nType] ) --> NIL
 *
 * $ARGUMENTS$
 * `nSvg` Drawing handle returned by `svgInit()`.
 * `nCx` Horizontal coordinate of the center.
 * `nCy` Vertical coordinate of the center.
 * `nR` Distance from the center to a corner in SVG units.
 * `cColor` SVG fill color.
 * `nType` `SVG_HEXAGON_POINTY` (default) or `SVG_HEXAGON_FLAT` from `svg.ch`.
 *
 * $RETURNS$
 * `NIL`.
 *
 * $DESCRIPTION$
 * Writes a regular hexagon filled with the supplied color. `SVG_HEXAGON_POINTY` has a corner at the top and at the bottom, `SVG_HEXAGON_FLAT` has a flat side there.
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
 * svgHexagon(), svgFilledPolygon(), Draw an SVG image
 *
 * $DOCEND$
 */

#include "svg.ch"

PROCEDURE Main()

   LOCAL nSvg := svgInit( "filled-hexagon.svg", 400, 200 )

   IF nSvg == 0
      RETURN
   ENDIF

   svgFilledHexagon( nSvg, 100, 100, 80, "#264D73" )
   svgFilledHexagon( nSvg, 300, 100, 80, "#C0392B", SVG_HEXAGON_FLAT )
   svgClose( nSvg )

RETURN
