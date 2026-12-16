/*
 * $DOC$
 * $NAME$
 * Fonts
 *
 * $ONELINER$
 * Choose the font of the screen, of GUI controls and use the built-in font
 *
 * $SYNTAX$
 * GtSetFont( "Consolas", 24, 12 )
 * oControl:font := guiFont():New( 14, .T., .F., "Segoe UI" )
 *
 * $ARGUMENTS$
 *
 * $RETURNS$
 *
 * $DESCRIPTION$
 * **Which font a program has.** The screen has one font, and every cell of
 * the screen has the same size. The screen driver that the program requests
 * decides which font it is:
 *
 * | Driver | Font at the start | Can the program change it |
 * |---|---|---|
 * | GTWVT | Courier New, 20 pixels high | Yes, to a fixed-width font of Windows |
 * | GTXWC | fixed, 9 by 18 pixels, from the package xfonts-base | Yes, to an X11 bitmap font of 9 by 18 pixels |
 * | GTSDL3 | the built-in xDev font, 9 by 18 pixels | No |
 * | GTGLFW | the built-in xDev font, 9 by 18 pixels | No |
 * | GTANSI | the font of the terminal | No, the user sets it in the terminal |
 *
 * **Change the font of the screen.** Call GtSetFont() with a name, a height
 * and a width in pixels. Each argument can be left out:
 *
 * | Call | Result |
 * |---|---|
 * | `GtSetFont( "Consolas", 24, 12 )` | another font in a cell of about 12 by 24 pixels |
 * | `GtSetFont( "Consolas" )` | another font, the same size |
 * | `GtSetFont( NIL, 32, 16 )` | the same font, larger |
 * | `GtSetFontBold( .T. )` | bold letters |
 * | `GtSetFontSmooth( .T. )` | smooth edges of the letters, only in GTWVT |
 * | `GtSetResizeFont( .T. )` | the letters grow when the user makes the window larger |
 *
 * The window keeps its rows and columns and changes its size with the
 * cells. A width of half the height suits most fonts. When only the height
 * changes, the letters can become narrow.
 *
 * **Check the font.** GtGetFontName() returns the name, GtGetFontSize() the
 * height and GtGetFontWidth() the width of a cell. The size can differ from
 * the one asked for, because a font does not have every size.
 *
 * **Write letters of many languages.** Text in xDev is UTF-8, so write it
 * directly: `DispOutAt( 2, 2, "Zażółć gęślą jaźń" )`. No code page is set. A
 * character that is not on the keyboard can be given by its code:
 * `Chr( 0x2665 )` is a heart.
 *
 * **The built-in font.** It has 4766 characters in cells of 9 by 18 pixels.
 * It is a part of the program, so the computer of the user needs no font
 * file. It has:
 *
 * | Group | Examples |
 * |---|---|
 * | Latin letters of many languages | ą ć ę ł ń ó ś ź ż ä ß é ñ ř |
 * | Greek and Cyrillic | Ω λ π Ж Я ю |
 * | Armenian, Georgian, Hebrew and Thai | Ա ა א ก |
 * | Frames and blocks | ┌ ─ ┐ ╔ ═ ╗ ░ ▒ ▓ █ |
 * | Arrows and mathematics | ← ↑ → ↓ √ ∞ ≠ ≤ |
 * | Symbols | € ♥ ♠ ♔ ✓ |
 *
 * It has no Chinese or Arabic characters and no emoji. A character that the
 * font does not have is shown as the sign `�`.
 *
 * **Draw a character of your own.** GtSetGlyph() gives a character a picture
 * made of dots. It works in GTWVT, GTXWC, GTSDL3 and GTGLFW. The codes from
 * 0xE000 to 0xF8FF are free for it. The example below draws a heart.
 *
 * **Fonts in the GUI library.** GETs and tables use the built-in font, the
 * other controls use the font of Windows. A control gets another font
 * through its property `font`:
 *
 * | Font object | Result |
 * |---|---|
 * | `guiFont():New( 14, .T., .F., "Segoe UI" )` | Segoe UI, 14 points, bold |
 * | `guiFont():New( 12 )` | the font of Windows, 12 points |
 * | `guiFont():New( NIL, .F., .F., "xFont 9x18" )` | the built-in font in any control |
 *
 * Assign NIL to `font` to go back to the font of Windows.
 *
 * **Fonts in PDF files.** A PDF file has its own fonts and does not use the
 * font of the screen. The example pdf.prg loads a font file with
 * HPDF_LoadTTFontFromFile().
 *
 * $NOTES$
 * The font of the screen must have letters of one width. When Windows does
 * not have the font of the given name, GTWVT shows another fixed-width font
 * that Windows chooses, and GtGetFontName() still returns the given name.
 * GTXWC keeps the old font.
 *
 * GTXWC ends the program with a message when the package xfonts-base is not
 * installed.
 *
 * The built-in font needs no option and no `#include`. It is in the library
 * `libxfonts.a`, which xDev links automatically with GTSDL3, GTGLFW and the
 * GUI library. The font is in the public domain.
 *
 * **For C code.** The header `xfont-9x18.h` declares the characters and
 * their bitmaps, one 16-bit word for every row of pixels, the leftmost
 * pixel in the highest bit. `gtFindGlyphExact( code )` returns the index of
 * a character, or -1 when the font has none. `gtFindGlyph( code )` returns
 * the index of the sign for a missing character instead of -1.
 *
 * **To change the built-in font,** edit `9x18.bdf` and run the tool
 * `bdf-to-xfont.c` from the folder `user-lib/fonts`. It takes no arguments,
 * reads `9x18.bdf` and writes `xfont-9x18.h` and `src/xfont-9x18.c`. Every
 * character must fill the cell of 9 by 18 pixels. The libraries that use
 * the font are built again after that.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * User libraries Fonts
 *
 * $HEADER$
 *
 * $SEEALSO$
 * GtSetFont(), GtGetFontName(), GtGetFontSize(), GtGetFontWidth(), GtSetFontBold(), GtSetFontSmooth(), GtSetResizeFont(), GtSetGlyph(), guiFont, GTWVT, GTXWC, GTSDL3, GTGLFW
 *
 * $DOCEND$
 */

// Change GTWVT or GTXWC to GTSDL3 or GTGLFW to see the built-in font

#include "inkey.ch"
#include "setcurs.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nSize := GtGetFontSize()
   LOCAL nKey

   SetCursor( SC_NONE )
   s_MakeHeart()

   DO WHILE .T.

      s_ShowFont()
      nKey := Inkey( 0, INKEY_KEYBOARD + INKEY_GTEVENT )

      DO CASE
      CASE nKey == K_ESC .OR. nKey == K_CLOSE
         EXIT

      CASE nKey == Asc( "+" ) .AND. nSize < 40
         nSize += 2
         GtSetFont( NIL, nSize, Int( nSize / 2 ) )

      CASE nKey == Asc( "-" ) .AND. nSize > 12
         nSize -= 2
         GtSetFont( NIL, nSize, Int( nSize / 2 ) )

      CASE nKey == Asc( "b" )
         GtSetFontBold( !GtIsFontBold() )
      ENDCASE

   ENDDO

RETURN

// The name and the size of the font and the letters it shows
STATIC PROCEDURE s_ShowFont()

   LOCAL cWidth := LTrim( Str( GtGetFontWidth() ) )
   LOCAL cHeight := LTrim( Str( GtGetFontSize() ) )

   Cls()

   DispOutAt(  1, 2, "Font: " + GtGetFontName() + ", cell " + cWidth + " x " + cHeight, "W+/N" )

   DispOutAt(  3, 2, "Polish    Zażółć gęślą jaźń" )
   DispOutAt(  4, 2, "Greek     Ω λ π Σ" )
   DispOutAt(  5, 2, "Cyrillic  Ж Я ю д" )
   DispOutAt(  6, 2, "Frames    ┌──┬──┐ ╔══╦══╗ ░▒▓█" )
   DispOutAt(  7, 2, "Signs     € ← ↑ → ↓ √ ∞ ≠ ≤" )

   DispOutAt(  9, 2, "My heart  " + Replicate( Chr( 0xE000 ), 3 ), "R+/N" )

   DispOutAt( 11, 2, "+ larger   - smaller   b bold   Esc end", "GR+/N" )

RETURN

// A picture for the free character 0xE000: a dot is the background
STATIC PROCEDURE s_MakeHeart()

   LOCAL cPicture := ""

   cPicture += ".........."
   cPicture += "..##..##.."
   cPicture += ".########."
   cPicture += ".########."
   cPicture += ".########."
   cPicture += "..######.."
   cPicture += "...####..."
   cPicture += "....##...."
   cPicture += ".........."
   cPicture += ".........."

   GtSetGlyph( 0xE000, 10, 10, cPicture )

RETURN
