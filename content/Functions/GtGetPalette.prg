/*
 * $DOC$
 * $NAME$
 * GtGetPalette()
 *
 * $ONELINER$
 * Return one color of the palette of 16 colors
 *
 * $SYNTAX$
 * GtGetPalette( nIndex ) --> nRGB
 *
 * $ARGUMENTS$
 * `nIndex`: the number of the color in the palette, from 0 to 15. A
 * number with a fraction is cut to its whole part.
 *
 * $RETURNS$
 * The color as `0x00BBGGRR`: red in the lowest byte, green in the second
 * byte and blue in the third, each from 0 to 255. 0 for an index outside
 * 0 to 15.
 *
 * $DESCRIPTION$
 * Every screen driver keeps a palette of 16 colors. The colors of
 * SetColor() are numbers into this palette, as ColorToN() gives them:
 * the color of the text is the low half of the number, the background the
 * high half. GtGetPalette() reads one color of the palette,
 * GtSetPalette() changes it.
 *
 * All five drivers start with the same palette:
 *
 * | Index | Color | nRGB |
 * |---|---|---|
 * | 0 | `N` | `0x000000` |
 * | 1 | `B` | `0xAA0000` |
 * | 2 | `G` | `0x00AA00` |
 * | 3 | `BG` | `0xAAAA00` |
 * | 4 | `R` | `0x0000AA` |
 * | 5 | `RB` | `0xAA00AA` |
 * | 6 | `GR` | `0x0055AA` |
 * | 7 | `W` | `0xAAAAAA` |
 * | 8 | `N+` | `0x555555` |
 * | 9 | `B+` | `0xFF5555` |
 * | 10 | `G+` | `0x55FF55` |
 * | 11 | `BG+` | `0xFFFF55` |
 * | 12 | `R+` | `0x5555FF` |
 * | 13 | `RB+` | `0xFF55FF` |
 * | 14 | `GR+` | `0x55FFFF` |
 * | 15 | `W+` | `0xFFFFFF` |
 *
 * GTWVT, GTXWC, GTSDL3, GTGLFW and GTANSI all keep the palette, so
 * GtGetPalette() returns the same value in each of them, also when the
 * screen cannot show the color.
 *
 * $NOTES$
 * The bytes are in the reverse order of SetColorExt() and DispOutAtExt(),
 * which take `0xRRGGBB`. Pure red is `0x0000FF` for GtGetPalette() and
 * `0xFF0000` for SetColorExt().
 *
 * An index outside 0 to 15 is not an error. The result 0 cannot be told
 * from black.
 *
 * GtGetPalette() reads one color only. There is no form that returns the
 * whole palette as an array.
 *
 * GtGetPalette() needs a screen driver. Without one it raises error 1901.
 * `nIndex` that is missing or not a number raises argument error 1102,
 * also without a screen driver.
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
 * GtSetPalette(), SetColor(), SetColorExt(), ColorToN(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nOld := GtGetPalette( 1 )

   s_Check( 'GtGetPalette( 1 ) is numeric    ', ValType( nOld ), "N" )
   s_Check( 'Index 0 is black 0x000000       ', GtGetPalette( 0 ), 0x000000 )
   s_Check( 'Index 1 is blue 0xAA0000        ', nOld, 0xAA0000 )
   s_Check( 'Index 4 is red 0x0000AA         ', GtGetPalette( 4 ), 0x0000AA )
   s_Check( 'Index 6 is brown 0x0055AA       ', GtGetPalette( 6 ), 0x0055AA )
   s_Check( 'Index 15 is white 0xFFFFFF      ', GtGetPalette( 15 ), 0xFFFFFF )
   s_Check( 'Color "R+/N" is index 12        ', GtGetPalette( ColorToN( "R+/N" ) ), 0x5555FF )

   GtSetPalette( 1, 0x804000 )
   s_Check( 'After GtSetPalette( 1, ... )    ', GtGetPalette( 1 ), 0x804000 )
   s_Check( 'Index 1.9 is cut to 1           ', GtGetPalette( 1.9 ), 0x804000 )

   s_Check( 'Index 16 gives 0                ', GtGetPalette( 16 ), 0 )
   s_Check( 'Index -1 gives 0                ', GtGetPalette( -1 ), 0 )
   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtGetPalette() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtGetPalette( NIL ) } ), 1102 )
   s_Check( 'Text: error 1102                ', s_ErrorCode( {|| GtGetPalette( "1" ) } ), 1102 )

   GtSetPalette( 1, nOld )
   s_Check( 'Color restored                  ', GtGetPalette( 1 ), nOld )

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
