/*
 * $DOC$
 * $NAME$
 * GtSetPalette()
 *
 * $ONELINER$
 * Change one color of the palette of 16 colors
 *
 * $SYNTAX$
 * GtSetPalette( nIndex, nRGB ) --> NIL
 *
 * $ARGUMENTS$
 * `nIndex`: the number of the color in the palette, from 0 to 15, as
 * ColorToN() counts the colors of SetColor(): 0 `N`, 1 `B`, 2 `G`,
 * 3 `BG`, 4 `R`, 5 `RB`, 6 `GR`, 7 `W`, and 8 to 15 the same colors
 * with `+`.
 *
 * `nRGB`: the new color as `0x00BBGGRR`, from 0 to 0xFFFFFF: red in the
 * lowest byte, green in the second byte and blue in the third.
 *
 * A number with a fraction is cut to its whole part.
 *
 * $RETURNS$
 * NIL. The color from before the call is not returned. Read it first
 * with GtGetPalette().
 *
 * $DESCRIPTION$
 * GtSetPalette() gives one of the 16 colors of SetColor() a new value.
 * The driver draws the whole screen again, so the cells written before in
 * this color change too. GtGetPalette() returns the new value at once.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW show the new color exactly.
 * - GTANSI keeps the new color. A terminal of 24-bit colors shows it
 *   exactly, a terminal of 256 colors shows the nearest of its colors. A
 *   terminal of 16 colors shows its own colors, the new value changes
 *   nothing on the screen.
 *
 * Cells written with SetColorExt() or DispOutAtExt() have colors of
 * their own and keep them.
 *
 * $NOTES$
 * The bytes are in the reverse order of SetColorExt(), which takes
 * `0xRRGGBB`. Pure red is `GtSetPalette( 4, 0x0000FF )`.
 *
 * GtSetPalette() changes one color per call. There is no form that takes
 * the whole palette as an array.
 *
 * An index outside 0 to 15 or a color outside 0 to 0xFFFFFF raises no
 * error. The call changes nothing.
 *
 * GtSetPalette() needs a screen driver. Without one it raises error 1901.
 * `nIndex` or `nRGB` that is missing or not a number raises argument
 * error 1102, also without a screen driver.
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
 * GtGetPalette(), SetColor(), SetColorExt(), ColorToN(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aOld := {}
   LOCAL nIndex

   // the palette at the start, to give it back at the end
   FOR nIndex := 0 TO 15
      AAdd( aOld, GtGetPalette( nIndex ) )
   NEXT

   s_Check( 'GtSetPalette() gives NIL        ', GtSetPalette( 1, 0x804000 ), NIL )
   s_Check( 'Color 1 changed                 ', GtGetPalette( 1 ), 0x804000 )
   s_Check( 'Color 2 kept                    ', GtGetPalette( 2 ), aOld[ 3 ] )

   GtSetPalette( 2.7, 0x00FF00 )
   s_Check( 'Index 2.7 is cut to 2           ', GtGetPalette( 2 ), 0x00FF00 )

   GtSetPalette( 1, 0x1000000 )
   s_Check( 'Above 0xFFFFFF is ignored       ', GtGetPalette( 1 ), 0x804000 )
   GtSetPalette( 1, -1 )
   s_Check( 'Negative color is ignored       ', GtGetPalette( 1 ), 0x804000 )
   GtSetPalette( 16, 0 )
   s_Check( 'Index 16 changes nothing        ', GtGetPalette( 15 ), aOld[ 16 ] )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetPalette() } ), 1102 )
   s_Check( 'No color: error 1102            ', s_ErrorCode( {|| GtSetPalette( 1 ) } ), 1102 )
   s_Check( 'Text index: error 1102          ', s_ErrorCode( {|| GtSetPalette( "1", 0 ) } ), 1102 )
   s_Check( 'Logical color: error 1102       ', s_ErrorCode( {|| GtSetPalette( 1, .T. ) } ), 1102 )
   s_Check( 'An error keeps the color        ', GtGetPalette( 1 ), 0x804000 )

   FOR nIndex := 0 TO 15
      GtSetPalette( nIndex, aOld[ nIndex + 1 ] )
   NEXT
   s_Check( 'Color 1 restored                ', GtGetPalette( 1 ), aOld[ 2 ] )
   s_Check( 'Color 2 restored                ', GtGetPalette( 2 ), aOld[ 3 ] )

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
